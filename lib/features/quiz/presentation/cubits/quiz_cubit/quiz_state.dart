part of 'quiz_cubit.dart';

sealed class QuizState extends Equatable {
  const QuizState();

  @override
  List<Object> get props => [];
}

class QuizInitial extends QuizState {}

class QuizLoading extends QuizState {}

class QuizLoaded extends QuizState {
  final QuizEntity quiz;
  final int currentIndex;
  final Map<int, int> answers;

  const QuizLoaded({
    required this.quiz,
    required this.currentIndex,
    required this.answers,
  });

  @override
  List<Object> get props => [quiz, currentIndex, answers];
}

class QuizSubmitting extends QuizState {}

class QuizResultLoaded extends QuizState {
  final QuizResultEntity result;

  const QuizResultLoaded({required this.result});

  @override
  List<Object> get props => [result];
}

class QuizFailure extends QuizState {
  final String message;

  const QuizFailure(this.message);

  @override
  List<Object> get props => [message];
}
