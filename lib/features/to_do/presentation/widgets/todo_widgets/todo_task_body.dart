import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mentra/features/to_do/presentation/cubits/task_cubit/task_cubit.dart';
import 'package:mentra/features/to_do/presentation/cubits/task_cubit/task_state.dart';
import 'package:mentra/features/to_do/presentation/widgets/animated_task_item.dart';
import 'package:mentra/features/to_do/presentation/widgets/task_card.dart';
import 'package:skeletonizer/skeletonizer.dart';

class TodoTasksBody extends StatelessWidget {
  final TasksState state;
  final DateTime selectedDate;

  const TodoTasksBody({
    super.key,
    required this.state,
    required this.selectedDate,
  });

  @override
  Widget build(BuildContext context) {
    final tasks = context.read<TasksCubit>().getTasksForDate(selectedDate);

    if (state.isLoading) {
      return SliverList.builder(
        itemCount: 5,
        itemBuilder: (_, __) {
          return Skeletonizer(
            enabled: true,
            child: TaskCard(
              isCompleted: false,
              taskName: 'Loading...',
              taskDate: DateTime.now(),
            ),
          );
        },
      );
    }

    if (tasks.isEmpty) {
      return const SliverFillRemaining(
        child: Center(child: Text("No tasks for this day")),
      );
    }

    return SliverList.builder(
      itemCount: tasks.length,
      itemBuilder: (context, index) {
        final task = tasks[index];

        return AnimatedTaskItem(
          key: ValueKey(task.id),
          task: task,
          isDeleting: state.deletingIds.contains(task.id),
        );
      },
    );
  }
}
