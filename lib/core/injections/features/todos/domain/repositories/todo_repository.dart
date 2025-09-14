import '../entities/todo.dart';

abstract class TodoRepository {
  Future<List<Todo>> getTodos();
  Future<void> addTodo(Todo todo);
  Future<Todo> deleteTodoAt(int index);
  Future<void> insertTodoAt(int index, Todo todo);
}
