import 'package:flutter/material.dart';
import '../../features/ui/screen/login_screen.dart';
import '../../features/ui/screen/register_screen.dart';
import '../../features/ui/screen/todo_list_screen.dart';
import '../../features/ui/screen/add_todo_screen.dart';

class AppRoutes {
  static const String login = '/login';
  static const String register = '/register';
  static const String todo = '/todo';
  static const String addTodo = '/add_todo';

  static Map<String, WidgetBuilder> getRoutes() {
    return {
      login: (context) => const LoginScreen(),
      register: (context) => const RegisterScreen(),
      todo: (context) => const TodoListScreen(),
      addTodo: (context) => const AddTodoScreen(),
    };
  }
}
