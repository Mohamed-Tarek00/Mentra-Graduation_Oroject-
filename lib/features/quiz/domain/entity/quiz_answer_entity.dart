import 'package:equatable/equatable.dart';

class QuizAnswerEntity extends Equatable {
  final int questionId;
  final int selectedAnswerId;

  const QuizAnswerEntity({
    required this.questionId,
    required this.selectedAnswerId,
  });

  @override
  List<Object?> get props => [questionId, selectedAnswerId];
}