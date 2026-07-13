import 'package:mentra/features/to_do/domain/entities/task_entity.dart';

enum TaskListActionType { add, remove, none }

class TaskListAction {
  final TaskListActionType type;
  final TaskEntity task;
  final int? index;

  TaskListAction({required this.type, required this.task, this.index});
}
