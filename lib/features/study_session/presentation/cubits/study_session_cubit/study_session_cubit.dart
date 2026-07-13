import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'study_session_state.dart';

class StudySessionCubit extends Cubit<StudySessionState> {
  StudySessionCubit() : super(const StudySessionState());

  void changeTab(int index) {
    if (state.currentIndex == index) return;
    emit(state.copyWith(currentIndex: index));
  }

}
