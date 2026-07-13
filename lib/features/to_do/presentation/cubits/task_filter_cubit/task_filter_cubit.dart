import 'package:flutter_bloc/flutter_bloc.dart';
import 'task_filter_state.dart';

class TaskFilterCubit extends Cubit<TaskFilterState> {
  TaskFilterCubit() : super(TaskFilterState.initial());

  void selectDate(DateTime date) {
    emit(state.copyWith(selectedDate: date));
  }
}
