part of 'taskmanager_bloc.dart';

@immutable
sealed class TaskmanagerEvent {}

final class LoadTasksEvent extends TaskmanagerEvent {}

final class AddTaskEvent extends TaskmanagerEvent {
  final String title;

  AddTaskEvent({required this.title});
}

final class DeleteTaskEvent extends TaskmanagerEvent {
  final int index;

  DeleteTaskEvent({required this.index});
}

final class ToggleTaskEvent extends TaskmanagerEvent {
  final int index;

  ToggleTaskEvent({required this.index});
}
