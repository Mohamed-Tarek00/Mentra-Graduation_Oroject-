import '../../domain/entity/quiz_answer_entity.dart';

class QuizAnswerModel {
  final int questionId;
  final int selectedAnswerId;

  const QuizAnswerModel({
    required this.questionId,
    required this.selectedAnswerId,
  });

  factory QuizAnswerModel.fromEntity(QuizAnswerEntity entity) {
    return QuizAnswerModel(
      questionId: entity.questionId,
      selectedAnswerId: entity.selectedAnswerId,
    );
  }

  Map<String, dynamic> toJson() {
    return {"questionId": questionId, "selectedAnswerId": selectedAnswerId};
  }

  QuizAnswerEntity toEntity() {
    return QuizAnswerEntity(
      questionId: questionId,
      selectedAnswerId: selectedAnswerId,
    );
  }
}
