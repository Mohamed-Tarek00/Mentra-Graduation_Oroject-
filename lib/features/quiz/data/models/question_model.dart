import 'package:mentra/features/quiz/data/models/answer_model.dart';
import 'package:mentra/features/quiz/domain/entity/question_entity.dart';

class QuestionModel {
  final int id;
  final String text;
  final List<AnswerModel> answers;

  const QuestionModel({
    required this.id,
    required this.text,
    required this.answers,
  });

  factory QuestionModel.fromJson(Map<String, dynamic> json) {
    return QuestionModel(
      id: json['id'] as int? ?? 0,
      text: json['text'] as String? ?? '',
      answers: (json['answers'] as List<dynamic>? ?? [])
          .map((e) => AnswerModel.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'text': text,
      'answers': answers.map((e) => e.toJson()).toList(),
    };
  }

  QuestionEntity toEntity() {
    return QuestionEntity(
      id: id,
      text: text,
      answers: answers.map((e) => e.toEntity()).toList(),
    );
  }

  factory QuestionModel.fromEntity(QuestionEntity entity) {
    return QuestionModel(
      id: entity.id,
      text: entity.text,
      answers: entity.answers.map((e) => AnswerModel.fromEntity(e)).toList(),
    );
  }
}
