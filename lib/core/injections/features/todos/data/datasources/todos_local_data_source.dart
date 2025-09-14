import 'package:hive/hive.dart';
import '../models/todo_model.dart';

abstract class TodosLocalDataSource {
  Future<List<TodoModel>> getTodos();
  Future<void> addTodo(TodoModel todo);
  Future<TodoModel> deleteTodoAt(int index);
  Future<void> insertTodoAt(int index, TodoModel todo);
}

class TodosLocalDataSourceImpl implements TodosLocalDataSource {
  final Box box;
  static const String _key = 'todos';

  TodosLocalDataSourceImpl(this.box);

  List<dynamic> _rawList() =>
      List<dynamic>.from(box.get(_key, defaultValue: <dynamic>[]));

  @override
  Future<void> addTodo(TodoModel todo) async {
    final list = _rawList();
    list.add(todo.toMap());
    await box.put(_key, list);
  }

  @override
  Future<TodoModel> deleteTodoAt(int index) async {
    final list = _rawList();
    final removed = list.removeAt(index);
    await box.put(_key, list);
    return TodoModel.fromMap(Map<dynamic, dynamic>.from(removed));
  }

  @override
  Future<List<TodoModel>> getTodos() async {
    final raw = _rawList();
    return raw
        .map((e) => TodoModel.fromMap(Map<dynamic, dynamic>.from(e)))
        .toList();
  }

  @override
  Future<void> insertTodoAt(int index, TodoModel todo) async {
    final list = _rawList();
    if (index >= 0 && index <= list.length) {
      list.insert(index, todo.toMap());
    } else {
      list.add(todo.toMap());
    }
    await box.put(_key, list);
  }
}
