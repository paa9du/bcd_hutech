import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hutech/core/injections/features/todos/domain/entities/todo.dart';
import 'package:hutech/core/injections/features/todos/domain/usecases/add_todo.dart';
import 'package:hutech/core/injections/features/todos/domain/usecases/delete_todo.dart';
import 'package:hutech/core/injections/features/todos/domain/usecases/get_todos.dart';
import 'package:hutech/core/injections/features/todos/domain/usecases/insert_todo_at.dart';
import 'todo_event.dart';
import 'todo_state.dart';

class TodoBloc extends Bloc<TodoEvent, TodoState> {
  final GetTodos getTodos;
  final AddTodo addTodo;
  final DeleteTodo deleteTodo;
  final InsertTodoAt insertTodoAt;

  // Keep last deleted item for undo
  Todo? lastDeleted;
  int? lastDeletedIndex;

  TodoBloc({
    required this.getTodos,
    required this.addTodo,
    required this.deleteTodo,
    required this.insertTodoAt,
  }) : super(TodosLoading()) {
    on<LoadTodosEvent>((event, emit) async {
      emit(TodosLoading());
      try {
        final todos = await getTodos();
        emit(TodosLoaded(todos));
      } catch (e) {
        emit(TodosError('Could not load todos'));
      }
    });

    on<AddTodoEvent>((event, emit) async {
      try {
        final newTodo = Todo(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          title: event.title,
          description: event.description,
          createdAt: DateTime.now(),
        );
        await addTodo(newTodo);
        final list = await getTodos();
        emit(TodosLoaded(list));
      } catch (e) {
        emit(TodosError('Could not add todo'));
      }
    });

    on<DeleteTodoEvent>((event, emit) async {
      try {
        // delete and remember
        final deleted = await deleteTodo(event.index);
        lastDeleted = deleted;
        lastDeletedIndex = event.index;
        final list = await getTodos();
        emit(TodosLoaded(list));
      } catch (e) {
        emit(TodosError('Could not delete todo'));
      }
    });

    on<RestoreTodoEvent>((event, emit) async {
      try {
        if (lastDeleted != null && lastDeletedIndex != null) {
          await insertTodoAt(lastDeletedIndex!, lastDeleted!);
          lastDeleted = null;
          lastDeletedIndex = null;
          final list = await getTodos();
          emit(TodosLoaded(list));
        }
      } catch (e) {
        emit(TodosError('Could not restore todo'));
      }
    });
  }
}
