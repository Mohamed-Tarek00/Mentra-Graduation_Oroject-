import 'package:mentra/features/study_session/domain/entities/quiz_question_entity.dart';

class QuizQuestionModel {
  final String question;
  final List<String> options;
  final int correctAnswerIndex;

  const QuizQuestionModel({
    required this.question,
    required this.options,
    required this.correctAnswerIndex,
  });

  factory QuizQuestionModel.fromJson(Map<String, dynamic> json) {
    return QuizQuestionModel(
      question: json['question'] as String? ?? '',
      options: List<String>.from(json['options'] ?? []),
      correctAnswerIndex: json['correctAnswerIndex'] as int? ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'question': question,
      'options': options,
      'correctAnswerIndex': correctAnswerIndex,
    };
  }

  QuizQuestionEntity toEntity() {
    return QuizQuestionEntity(
      question: question,
      options: options,
      correctAnswerIndex: correctAnswerIndex,
    );
  }

  factory QuizQuestionModel.fromEntity(QuizQuestionEntity entity) {
    return QuizQuestionModel(
      question: entity.question,
      options: entity.options,
      correctAnswerIndex: entity.correctAnswerIndex,
    );
  }
}
