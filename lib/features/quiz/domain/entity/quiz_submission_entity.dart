import 'package:equatable/equatable.dart';
import 'package:mentra/features/quiz/domain/entity/quiz_answer_entity.dart';

class QuizSubmissionEntity extends Equatable {
  final int quizId;
  final List<QuizAnswerEntity> answers;

  const QuizSubmissionEntity({required this.quizId, required this.answers});

  @override
  List<Object?> get props => [quizId, answers];
}
