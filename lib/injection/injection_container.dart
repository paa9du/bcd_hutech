import 'package:get_it/get_it.dart';
import 'package:hive/hive.dart';
import 'package:hutech/core/injections/features/todos/data/datasources/todos_local_data_source.dart';
import 'package:hutech/core/injections/features/todos/data/repositories/todo_repository_impl.dart';
import 'package:hutech/core/injections/features/todos/domain/usecases/add_todo.dart';
import 'package:hutech/core/injections/features/todos/domain/usecases/delete_todo.dart';
import 'package:hutech/core/injections/features/todos/domain/usecases/get_todos.dart';
import 'package:hutech/core/injections/features/todos/domain/usecases/insert_todo_at.dart';
import 'package:hutech/core/injections/features/todos/presentation/bloc/todo_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  final box = await Hive.openBox('todosBox');
  sl.registerSingleton<Box>(box);

  sl.registerLazySingleton<TodosLocalDataSource>(
    () => TodosLocalDataSourceImpl(sl<Box>()),
  );

  sl.registerLazySingleton(
    () => TodoRepositoryImpl(sl<TodosLocalDataSource>()),
  );

  sl.registerLazySingleton(() => GetTodos(sl<TodoRepositoryImpl>()));
  sl.registerLazySingleton(() => AddTodo(sl<TodoRepositoryImpl>()));
  sl.registerLazySingleton(() => DeleteTodo(sl<TodoRepositoryImpl>()));
  sl.registerLazySingleton(() => InsertTodoAt(sl<TodoRepositoryImpl>()));

  sl.registerFactory(
    () => TodoBloc(
      getTodos: sl<GetTodos>(),
      addTodo: sl<AddTodo>(),
      deleteTodo: sl<DeleteTodo>(),
      insertTodoAt: sl<InsertTodoAt>(),
    ),
  );
}
