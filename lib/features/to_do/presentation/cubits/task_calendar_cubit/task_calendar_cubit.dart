import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'task_calendar_state.dart';

class TaskCalendarCubit extends Cubit<TaskCalendarState> {
  TaskCalendarCubit()
    : super(
        TaskCalendarState(
          mode: CalendarMode.inline,
          focusedDay: DateTime.now(),
          selectedDay: DateTime.now(),
          dueDate: DateTime.now(),
        ),
      );

  void expand() {
    emit(state.copyWith(mode: CalendarMode.expanded));
  }

  void collapse() {
    emit(state.copyWith(mode: CalendarMode.inline));
  }

  void toggle() {
    final newMode = state.mode == CalendarMode.inline
        ? CalendarMode.expanded
        : CalendarMode.inline;

    emit(state.copyWith(mode: newMode));
  }

  void selectDay(DateTime selected, DateTime focused) {
    emit(
      state.copyWith(
        selectedDay: selected,
        focusedDay: focused,
        dueDate: selected,
      ),
    );
  }

  void nextMonth() {
    final newDate = DateTime(
      state.focusedDay.year,
      state.focusedDay.month + 1,
      1,
    );

    emit(state.copyWith(focusedDay: newDate));
  }

  void previousMonth() {
    final newDate = DateTime(
      state.focusedDay.year,
      state.focusedDay.month - 1,
      1,
    );

    emit(state.copyWith(focusedDay: newDate));
  }
  void selectTime(TimeOfDay time) {
    emit(state.copyWith(selectedTime: time));
  }
}
