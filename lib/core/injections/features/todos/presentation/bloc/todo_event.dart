import 'package:equatable/equatable.dart';

abstract class TodoEvent extends Equatable {
  const TodoEvent();
  @override
  List<Object?> get props => [];
}

class LoadTodosEvent extends TodoEvent {}

class AddTodoEvent extends TodoEvent {
  final String title;
  final String description;
  const AddTodoEvent(this.title, this.description);

  @override
  List<Object?> get props => [title, description];
}

class DeleteTodoEvent extends TodoEvent {
  final int index;
  const DeleteTodoEvent(this.index);
  @override
  List<Object?> get props => [index];
}

class RestoreTodoEvent extends TodoEvent {
  const RestoreTodoEvent();
}
