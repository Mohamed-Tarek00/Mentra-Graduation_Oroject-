import 'package:mentra/features/quiz/data/models/question_model.dart';
import 'package:mentra/features/quiz/domain/entity/quiz_entity.dart';

class QuizModel {
  final int id;
  final String title;
  final List<QuestionModel> questions;

  const QuizModel({
    required this.id,
    required this.title,
    required this.questions,
  });

  factory QuizModel.fromJson(Map<String, dynamic> json) {
    return QuizModel(
      id: json['id'] as int? ?? 0,
      title: json['title'] as String? ?? '',
      questions: (json['questions'] as List<dynamic>? ?? [])
          .map((e) => QuestionModel.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'questions': questions.map((e) => e.toJson()).toList(),
    };
  }

  QuizEntity toEntity() {
    return QuizEntity(
      id: id,
      title: title,
      questions: questions.map((e) => e.toEntity()).toList(),
    );
  }

  factory QuizModel.fromEntity(QuizEntity entity) {
    return QuizModel(
      id: entity.id,
      title: entity.title,
      questions: entity.questions
          .map((e) => QuestionModel.fromEntity(e))
          .toList(),
    );
  }
}
