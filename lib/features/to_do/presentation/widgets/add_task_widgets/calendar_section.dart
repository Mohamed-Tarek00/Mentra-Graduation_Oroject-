import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mentra/features/to_do/presentation/cubits/task_calendar_cubit/task_calendar_cubit.dart';
import 'package:mentra/features/to_do/presentation/cubits/task_calendar_cubit/task_calendar_state.dart';
import 'package:mentra/features/to_do/presentation/widgets/expandable_calendar.dart';

class CalendarSection extends StatelessWidget {
  const CalendarSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TaskCalendarCubit, TaskCalendarState>(
      builder: (context, state) {
        return AnimatedSize(
          duration: const Duration(milliseconds: 350),
          curve: Curves.easeInOutCubic,
          child: TaskCalendar(
            mode: state.mode,
            focusedDay: state.focusedDay,
            selectedDay: state.selectedDay,
            onDaySelected: (s, f) =>
                context.read<TaskCalendarCubit>().selectDay(s, f),
            onModeChanged: () => context.read<TaskCalendarCubit>().toggle(),
          ),
        );
      },
    );
  }
}
