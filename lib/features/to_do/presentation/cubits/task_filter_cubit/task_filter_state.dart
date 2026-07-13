import 'package:equatable/equatable.dart';

class TaskFilterState extends Equatable {
  final DateTime selectedDate;

  const TaskFilterState({required this.selectedDate});

  factory TaskFilterState.initial() {
    return TaskFilterState(selectedDate: DateTime.now());
  }

  TaskFilterState copyWith({DateTime? selectedDate}) {
    return TaskFilterState(selectedDate: selectedDate ?? this.selectedDate);
  }

  @override
  List<Object> get props => [selectedDate];
}
