import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_new_bloc/presentation/cubit/todo_cubit.dart';
import 'package:todo_new_bloc/presentation/pages/todo_list.dart';
import 'package:todo_new_bloc/presentation/pages/add_todo_page.dart';
import 'package:todo_new_bloc/core/constants/routes.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => TodoCubit(),
      child: MaterialApp(
        title: 'flutter demo',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        initialRoute: AppRoutes.home,
        routes: {
          AppRoutes.home: (_) => const TodoList(),
          AppRoutes.addTodo: (_) => AddTodoPage(),
        },
      ),
    );
  }
}
