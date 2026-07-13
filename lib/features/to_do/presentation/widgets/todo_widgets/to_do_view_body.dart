import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mentra/features/to_do/presentation/cubits/task_cubit/task_cubit.dart';
import 'package:mentra/features/to_do/presentation/cubits/task_cubit/task_state.dart';
import 'package:mentra/features/to_do/presentation/cubits/task_filter_cubit/task_filter_cubit.dart';
import 'package:mentra/features/to_do/presentation/cubits/task_filter_cubit/task_filter_state.dart';
import 'package:mentra/features/to_do/presentation/widgets/calendar_day_list.dart';
import 'package:mentra/features/to_do/presentation/widgets/todo_widgets/todo_task_header.dart';
import 'package:mentra/features/to_do/presentation/widgets/todo_widgets/todo_month_title.dart';
import 'package:mentra/features/to_do/presentation/widgets/todo_widgets/todo_task_body.dart';
import 'package:mentra/features/to_do/presentation/widgets/todo_widgets/todo_tasks_count.dart';

class ToDoViewBody extends StatelessWidget {
  const ToDoViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TasksCubit, TasksState>(
      builder: (context, taskState) {
        return BlocBuilder<TaskFilterCubit, TaskFilterState>(
          builder: (context, filterState) {
            return CustomScrollView(
              slivers: [
                const TodoMonthTitle(),
                const SliverToBoxAdapter(child: CalendarDayList()),
                SliverToBoxAdapter(child: SizedBox(height: 20.h)),
                const TodoTaskHeader(),
                SliverToBoxAdapter(child: SizedBox(height: 8.h)),
                TodoTasksCount(
                  isLoading: taskState.isLoading,
                  count: context
                      .read<TasksCubit>()
                      .getTasksForDate(filterState.selectedDate)
                      .length,
                ),
                SliverToBoxAdapter(child: SizedBox(height: 12.h)),
                TodoTasksBody(
                  state: taskState,
                  selectedDate: filterState.selectedDate,
                ),
              ],
            );
          },
        );
      },
    );
  }
}
