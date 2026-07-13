import 'package:equatable/equatable.dart';

class QuizQuestionEntity extends Equatable {
  final String question;
  final List<String> options;
  final int correctAnswerIndex;

  const QuizQuestionEntity({
    required this.question,
    required this.options,
    required this.correctAnswerIndex,
  });

  @override
  List<Object?> get props => [question, options, correctAnswerIndex];
}
