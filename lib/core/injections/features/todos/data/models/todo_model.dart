import '../../domain/entities/todo.dart';

class TodoModel {
  final String id;
  final String title;
  final String description;
  final DateTime createdAt;

  TodoModel({
    required this.id,
    required this.title,
    required this.description,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'title': title,
    'description': description,
    'createdAt': createdAt.toIso8601String(),
  };

  factory TodoModel.fromMap(Map<dynamic, dynamic> map) {
    return TodoModel(
      id: map['id'] as String,
      title: map['title'] as String,
      description: map['description'] as String,
      createdAt: DateTime.parse(map['createdAt'] as String),
    );
  }

  Todo toEntity() => Todo(
    id: id,
    title: title,
    description: description,
    createdAt: createdAt,
  );

  static TodoModel fromEntity(Todo t) => TodoModel(
    id: t.id,
    title: t.title,
    description: t.description,
    createdAt: t.createdAt,
  );
}
