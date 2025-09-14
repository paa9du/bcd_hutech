import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:hutech/core/injections/features/todos/presentation/pages/todo_card.dart';
import 'package:hutech/injection/injection_container.dart' as di;

import '../bloc/todo_bloc.dart';
import '../bloc/todo_event.dart';
import '../bloc/todo_state.dart';

import 'add_todo_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => di.sl<TodoBloc>()..add(LoadTodosEvent()),

      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            'Tasks - To Do',
            style: TextStyle(color: Colors.white, fontSize: 25),
          ),
          centerTitle: true,
          backgroundColor: Colors.lightGreen,
        ),
        body: const TodosListView(),
        floatingActionButton: FloatingActionButton(
          child: const Icon(Icons.add),
          onPressed: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => BlocProvider.value(
                  value: context.read<TodoBloc>(), // pass the same instance
                  child: const AddTodoPage(),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class TodosListView extends StatelessWidget {
  const TodosListView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TodoBloc, TodoState>(
      builder: (context, state) {
        if (state is TodosLoading) {
          return const Center(child: CircularProgressIndicator());
        } else if (state is TodosLoaded) {
          final todos = state.todos;
          if (todos.isEmpty) {
            return const Center(child: Text('No todos — tap + to add'));
          }
          return ListView.separated(
            padding: const EdgeInsets.all(12),
            itemCount: todos.length,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final todo = todos[index];
              return Slidable(
                key: Key(todo.id),
                endActionPane: ActionPane(
                  motion: const ScrollMotion(),
                  children: [
                    SlidableAction(
                      onPressed: (ctx) {
                        final bloc = context
                            .read<TodoBloc>(); // ✅ capture before snackbar
                        bloc.add(DeleteTodoEvent(index));

                        ScaffoldMessenger.of(context).hideCurrentSnackBar();
                        final snack = SnackBar(
                          content: Text('Deleted "${todo.title}"'),
                          duration: const Duration(seconds: 4),
                          action: SnackBarAction(
                            label: 'UNDO',
                            onPressed: () {
                              bloc.add(
                                const RestoreTodoEvent(),
                              ); // ✅ use bloc, not context.read
                            },
                          ),
                        );
                        ScaffoldMessenger.of(context).showSnackBar(snack);
                      },
                      backgroundColor: Colors.red,
                      foregroundColor: Colors.white,
                      icon: Icons.delete,
                      label: 'Delete',
                    ),
                  ],
                ),
                child: TodoCard(todo: todo),
              );
            },
          );
        } else if (state is TodosError) {
          return Center(child: Text(state.message));
        } else {
          return const SizedBox();
        }
      },
    );
  }
}
