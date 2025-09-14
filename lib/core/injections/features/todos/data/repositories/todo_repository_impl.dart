import '../../domain/entities/todo.dart';
import '../../domain/repositories/todo_repository.dart';
import '../datasources/todos_local_data_source.dart';
import '../models/todo_model.dart';

class TodoRepositoryImpl implements TodoRepository {
  final TodosLocalDataSource localDataSource;
  TodoRepositoryImpl(this.localDataSource);

  @override
  Future<void> addTodo(Todo todo) async {
    final model = TodoModel.fromEntity(todo);
    await localDataSource.addTodo(model);
  }

  @override
  Future<List<Todo>> getTodos() async {
    final models = await localDataSource.getTodos();
    return models.map((m) => m.toEntity()).toList();
  }

  @override
  Future<Todo> deleteTodoAt(int index) async {
    final removedModel = await localDataSource.deleteTodoAt(index);
    return removedModel.toEntity();
  }

  @override
  Future<void> insertTodoAt(int index, Todo todo) async {
    final model = TodoModel.fromEntity(todo);
    await localDataSource.insertTodoAt(index, model);
  }
}
