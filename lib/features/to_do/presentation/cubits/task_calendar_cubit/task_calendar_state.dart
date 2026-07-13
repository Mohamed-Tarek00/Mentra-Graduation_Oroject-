import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

enum CalendarMode { inline, expanded }

class TaskCalendarState extends Equatable {
  final CalendarMode mode;
  final DateTime focusedDay;
  final DateTime? selectedDay;
  final DateTime? dueDate;
  final TimeOfDay? selectedTime;

  const TaskCalendarState({
    required this.mode,
    required this.focusedDay,
    required this.selectedDay,
    required this.dueDate, this.selectedTime,
  });

  TaskCalendarState copyWith({
    CalendarMode? mode,
    DateTime? focusedDay,
    DateTime? selectedDay,
    DateTime? dueDate,
    TimeOfDay? selectedTime,
  }) {
    return TaskCalendarState(
      mode: mode ?? this.mode,
      focusedDay: focusedDay ?? this.focusedDay,
      selectedDay: selectedDay ?? this.selectedDay,
      dueDate: dueDate ?? this.dueDate,
      selectedTime: selectedTime ?? this.selectedTime,
    );
  }

  @override
  List<Object?> get props => [mode, focusedDay, selectedDay, dueDate, selectedTime];
}
