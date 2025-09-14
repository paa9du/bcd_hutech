import '../repositories/todo_repository.dart';
import '../entities/todo.dart';

class InsertTodoAt {
  final TodoRepository repository;
  InsertTodoAt(this.repository);
  Future<void> call(int index, Todo todo) =>
      repository.insertTodoAt(index, todo);
}
