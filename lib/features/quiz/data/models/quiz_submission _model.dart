import 'package:mentra/features/quiz/domain/entity/quiz_submission_entity.dart';

import 'quiz_answer_model.dart';

class QuizSubmissionModel {
  final int quizId;
  final List<QuizAnswerModel> answers;

  const QuizSubmissionModel({required this.quizId, required this.answers});

  factory QuizSubmissionModel.fromEntity(QuizSubmissionEntity entity) {
    return QuizSubmissionModel(
      quizId: entity.quizId,
      answers: entity.answers
          .map((e) => QuizAnswerModel.fromEntity(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "quizId": quizId,
      "answers": answers.map((e) => e.toJson()).toList(),
    };
  }
}
