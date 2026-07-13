import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:mentra/features/to_do/presentation/cubits/task_filter_cubit/task_filter_cubit.dart';
import 'package:mentra/features/to_do/presentation/cubits/task_filter_cubit/task_filter_state.dart';
import 'package:mentra/features/to_do/presentation/widgets/calendar_day_card.dart';

class CalendarDayList extends StatelessWidget {
  const CalendarDayList({super.key});

  List<DateTime> _generateWeekDays() {
    final today = DateTime.now();
    return List.generate(7, (index) => today.add(Duration(days: index)));
  }

  @override
  Widget build(BuildContext context) {
    final weekDays = _generateWeekDays();

    return BlocBuilder<TaskFilterCubit, TaskFilterState>(
      builder: (context, state) {
        final selectedDate = state.selectedDate;

        return Padding(
          padding: EdgeInsets.only(left: 24.w),
          child: SizedBox(
            height: 120.h,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: weekDays.length,
              itemBuilder: (context, index) {
                final date = weekDays[index];

                final isSelected =
                    date.year == selectedDate.year &&
                    date.month == selectedDate.month &&
                    date.day == selectedDate.day;

                return CalendarDayCard(
                  dayName: DateFormat('EEE').format(date),
                  dayNumber: date.day,
                  isSelected: isSelected,
                  onTap: () {
                    context.read<TaskFilterCubit>().selectDate(date);
                  },
                );
              },
            ),
          ),
        );
      },
    );
  }
}
