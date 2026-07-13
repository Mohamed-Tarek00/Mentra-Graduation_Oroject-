import 'package:equatable/equatable.dart';
import 'package:mentra/features/to_do/data/models/task_list_action.dart';
import 'package:mentra/features/to_do/domain/entities/task_entity.dart';

class TasksState extends Equatable {
  final List<TaskEntity> tasks;

  final bool isLoading;
  final bool isAdding;

  final Set<int> deletingIds;
  final Set<int> togglingIds;

  final String? error;

  final TaskListAction? action;

  const TasksState({
    this.tasks = const [],
    this.isLoading = false,
    this.isAdding = false,
    this.deletingIds = const {},
    this.togglingIds = const {},
    this.error,
    this.action,
  });

  TasksState copyWith({
    List<TaskEntity>? tasks,
    bool? isLoading,
    bool? isAdding,
    Set<int>? deletingIds,
    Set<int>? togglingIds,
    String? error,
    TaskListAction? action,
  }) {
    return TasksState(
      tasks: tasks ?? this.tasks,
      isLoading: isLoading ?? this.isLoading,
      isAdding: isAdding ?? this.isAdding,
      deletingIds: deletingIds ?? this.deletingIds,
      togglingIds: togglingIds ?? this.togglingIds,
      error: error,
      action: action,
    );
  }

  @override
  List<Object?> get props => [
    tasks,
    isLoading,
    isAdding,
    deletingIds,
    togglingIds,
    error,
    action,
  ];
}
