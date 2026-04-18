part of 'taskmanager_bloc.dart';

@immutable
sealed class TaskmanagerState {}

final class TaskmanagerInitialState extends TaskmanagerState {}

final class TaskmanagerLoadingState extends TaskmanagerState {}

final class TaskmanagerLoadedState extends TaskmanagerState {
  final List<Task> tasks;

  TaskmanagerLoadedState({required this.tasks});

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TaskmanagerLoadedState &&
          runtimeType == other.runtimeType &&
          tasks == other.tasks;

  @override
  int get hashCode => tasks.hashCode;
}

final class TaskmanagerErrorState extends TaskmanagerState {
  final String message;

  TaskmanagerErrorState({required this.message});
}
