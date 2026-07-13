part of 'study_session_cubit.dart';

class StudySessionState extends Equatable {
  final int currentIndex; 

  const StudySessionState({this.currentIndex = 0});

  StudySessionState copyWith({int? currentIndex}) {
    return StudySessionState(currentIndex: currentIndex ?? this.currentIndex);
  }

  @override
  List<Object?> get props => [currentIndex];
}
