import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_app1/features/ui/screen/bloc/taskmanager_bloc.dart';

class TodoListScreen extends StatelessWidget {
  const TodoListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Todo List'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              Navigator.pushReplacementNamed(context, '/login');
            },
          ),
        ],
      ),
      body: BlocBuilder<TaskmanagerBloc, TaskmanagerState>(
        builder: (context, state) {
          if (state is TaskmanagerLoadedState) {
            return ListView.builder(
              itemCount: state.tasks.length,
              itemBuilder: (context, index) {
                final task = state.tasks[index];
                return CheckboxListTile(
                  value: task.isCompleted,
                  onChanged: (value) {
                    context.read<TaskmanagerBloc>().add(
                      ToggleTaskEvent(index: index),
                    );
                  },
                  title: Text(task.title),
                  subtitle: Text(task.description),
                  controlAffinity: ListTileControlAffinity.leading,
                  secondary: IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () {
                      context.read<TaskmanagerBloc>().add(
                        DeleteTaskEvent(index: index),
                      );
                    },
                  ),
                  activeColor: Theme.of(context).colorScheme.primary,
                );
              },
            );
          }
          return const Center(child: CircularProgressIndicator());
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final bloc = context.read<TaskmanagerBloc>();
          final result = await Navigator.pushNamed(context, '/add_todo');
          if (result != null && result is String) {
            bloc.add(AddTaskEvent(title: result));
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
