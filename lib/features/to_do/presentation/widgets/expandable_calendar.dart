import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mentra/features/to_do/presentation/cubits/task_calendar_cubit/task_calendar_state.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:intl/intl.dart';
import 'package:mentra/core/constant.dart';
import 'package:mentra/core/utils/font_styles.dart';

class TaskCalendar extends StatelessWidget {
  const TaskCalendar({
    super.key,
    required this.mode,
    required this.focusedDay,
    required this.selectedDay,
    required this.onDaySelected,
    required this.onModeChanged,
  });

  final CalendarMode mode;
  final DateTime focusedDay;
  final DateTime? selectedDay;

  final Function(DateTime selected, DateTime focused) onDaySelected;
  final VoidCallback onModeChanged;

  bool get isExpanded => mode == CalendarMode.expanded;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOutCubic,

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 18)],
      ),

      child: ClipRRect(
        borderRadius: BorderRadius.circular(12.r),

        child: TableCalendar(
          firstDay: DateTime(2020),
          lastDay: DateTime(2035),
          focusedDay: focusedDay,

          selectedDayPredicate: (day) => isSameDay(selectedDay, day),

          onDaySelected: onDaySelected,

          calendarFormat: isExpanded
              ? CalendarFormat.month
              : CalendarFormat.week,

          headerVisible: false,

          availableGestures: AvailableGestures.horizontalSwipe,

          daysOfWeekHeight: 32.h,

          calendarStyle: CalendarStyle(
            defaultTextStyle: FontStyles.textStyle16.copyWith(color: textColor),

            weekendTextStyle: FontStyles.textStyle16.copyWith(color: textColor),

            selectedTextStyle: FontStyles.textStyle16.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),

            todayTextStyle: FontStyles.textStyle16.copyWith(color: textColor),

            todayDecoration: const BoxDecoration(color: Colors.transparent),

            selectedDecoration: BoxDecoration(
              color: kPrimaryColor,
              border: Border.all(color: kPrimaryColor.withOpacity(.1)),
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: const Color(0xffA9C7FF).withOpacity(0.3),
                  blurRadius: 8,
                ),
              ],
            ),
          ),

          calendarBuilders: CalendarBuilders(
            headerTitleBuilder: (context, day) {
              return GestureDetector(
                onTap: onModeChanged, // 🔥 toggle from header
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 8.h),
                  child: Text(
                    DateFormat.yMMM().format(day),
                    style: FontStyles.textStyle16.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
