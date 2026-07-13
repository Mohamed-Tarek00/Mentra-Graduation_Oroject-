import 'package:mentra/features/quiz/domain/entity/answer_entity.dart';

class AnswerModel {
  final int id;
  final String text;
  final int score;

  const AnswerModel({
    required this.id,
    required this.text,
    required this.score,
  });

  factory AnswerModel.fromJson(Map<String, dynamic> json) {
    return AnswerModel(
      id: json['id'] as int? ?? 0,
      text: json['text'] as String? ?? '',
      score: json['score'] as int? ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'text': text, 'score': score};
  }

  AnswerEntity toEntity() {
    return AnswerEntity(id: id, text: text, score: score);
  }

  factory AnswerModel.fromEntity(AnswerEntity entity) {
    return AnswerModel(id: entity.id, text: entity.text, score: entity.score);
  }
}
