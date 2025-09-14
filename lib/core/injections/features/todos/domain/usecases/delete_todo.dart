import '../repositories/todo_repository.dart';
import '../entities/todo.dart';

class DeleteTodo {
  final TodoRepository repository;
  DeleteTodo(this.repository);
  Future<Todo> call(int index) => repository.deleteTodoAt(index);
}
