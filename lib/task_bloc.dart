import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

// Events
abstract class TaskEvent extends Equatable {
  const TaskEvent();

  @override
  List<Object> get props => [];
}

class AddTaskEvent extends TaskEvent {
  final String task;

  const AddTaskEvent(this.task);

  @override
  List<Object> get props => [task];
}

class DeleteTaskEvent extends TaskEvent {
  final int index;

  const DeleteTaskEvent(this.index);

  @override
  List<Object> get props => [index];
}

// States
class TaskState extends Equatable {
  final List<String> tasks;

  const TaskState(this.tasks);

  @override
  List<Object> get props => [tasks];
}

// Bloc
class TaskBloc extends Bloc<TaskEvent, TaskState> {
  TaskBloc() : super(const TaskState([])) {
    on<AddTaskEvent>((event, emit) {
      final updatedTasks = List<String>.from(state.tasks)..add(event.task);
      emit(TaskState(updatedTasks));
    });

    on<DeleteTaskEvent>((event, emit) {
      final updatedTasks = List<String>.from(state.tasks)..removeAt(event.index);
      emit(TaskState(updatedTasks));
    });
  }
}
