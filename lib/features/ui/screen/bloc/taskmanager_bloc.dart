import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:todo_app1/features/data/models/task_data_class.dart';
import 'package:todo_app1/features/data/repos/dummy_task_list.dart';

part 'taskmanager_event.dart';
part 'taskmanager_state.dart';

class TaskmanagerBloc extends Bloc<TaskmanagerEvent, TaskmanagerState> {
  List<Task> _tasks = List.from(dummyTasks);

  TaskmanagerBloc() : super(TaskmanagerInitialState()) {
    on<LoadTasksEvent>((event, emit) {
      emit(TaskmanagerLoadedState(tasks: _tasks));
    });

    on<AddTaskEvent>((event, emit) {
      final newTask = Task(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        title: event.title,
      );
      _tasks = List.from(_tasks)..add(newTask);
      emit(TaskmanagerLoadedState(tasks: _tasks));
    });

    on<DeleteTaskEvent>((event, emit) {
      if (event.index >= 0 && event.index < _tasks.length) {
        _tasks = List.from(_tasks)..removeAt(event.index);
        emit(TaskmanagerLoadedState(tasks: _tasks));
      }
    });

    on<ToggleTaskEvent>((event, emit) {
      if (event.index >= 0 && event.index < _tasks.length) {
        _tasks = List.from(_tasks);
        _tasks[event.index] = _tasks[event.index].copyWith(
          isCompleted: !_tasks[event.index].isCompleted,
        );
        emit(TaskmanagerLoadedState(tasks: _tasks));
      }
    });

    add(LoadTasksEvent()); // Load initial tasks after registering handlers
  }
}
