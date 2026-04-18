import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_app1/core/api/dio_manager.dart';
import 'core/routes/app_routes.dart';
import 'features/ui/screen/bloc/taskmanager_bloc.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<TaskmanagerBloc>(create: (context) => TaskmanagerBloc()),
      ],
      child: MaterialApp(
        title: 'Todo App',
        theme: ThemeData(primarySwatch: Colors.blue),
        initialRoute: AppRoutes.todo,
        routes: AppRoutes.getRoutes(),
      ),
    );
  }
}
