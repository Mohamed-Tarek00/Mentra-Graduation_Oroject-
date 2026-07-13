import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mentra/features/to_do/domain/entities/task_entity.dart';
import 'package:mentra/features/to_do/presentation/cubits/task_cubit/task_cubit.dart';
import 'package:mentra/features/to_do/presentation/widgets/task_card.dart';

class AnimatedTaskItem extends StatelessWidget {
  final TaskEntity task;
  final bool isDeleting;

  const AnimatedTaskItem({
    super.key,
    required this.task,
    required this.isDeleting,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      duration: const Duration(milliseconds: 350),
      opacity: isDeleting ? 0.0 : 1.0,
      child: AnimatedSize(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeInOut,
        child: isDeleting
            ? const SizedBox.shrink()
            : TaskCard(
                isCompleted: task.isCompleted,
                taskName: task.title,
                taskDate: task.dueDate,
                toggleTask: () {
                  context.read<TasksCubit>().toggleTask(task.id);
                },
                deleteTask: () {
                  context.read<TasksCubit>().deleteTask(task.id);
                },
              ),
      ),
    );
  }
}
