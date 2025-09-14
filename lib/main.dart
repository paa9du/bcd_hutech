import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:hutech/core/injections/features/todos/presentation/bloc/todo_bloc.dart';
import 'package:hutech/core/injections/features/todos/presentation/bloc/todo_event.dart';
import 'package:hutech/core/injections/features/todos/presentation/pages/homePage.dart';
import 'injection/injection_container.dart' as di;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await di.init();
  runApp(const TodoApp());
}

class TodoApp extends StatelessWidget {
  const TodoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Clean Todo BLoC',
      theme: ThemeData(primarySwatch: Colors.indigo, useMaterial3: true),
      home: BlocProvider(
        create: (_) => di.sl<TodoBloc>()..add(LoadTodosEvent()),
        child: const HomePage(),
      ),
      debugShowCheckedModeBanner: false,
    );
  }
}
