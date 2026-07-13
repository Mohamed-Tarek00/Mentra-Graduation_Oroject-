import 'package:mentra/features/quiz/domain/entity/user_settings.dart';

class QuizResultModel {
  final int totalScore;
  final String level;
  final String recommendationMessage;
  final int studyTime;
  final int breakTime;

  const QuizResultModel({
    required this.totalScore,
    required this.level,
    required this.recommendationMessage,
    required this.studyTime,
    required this.breakTime,
  });
  factory QuizResultModel.fromJson(Map<String, dynamic> json) {
    return QuizResultModel(
      totalScore: json['totalScore'] ?? 0,
      level: json['level'] ?? '',
      recommendationMessage: json['recommendationMessage'] ?? '',
      studyTime: json['studyTime'] ?? 0,
      breakTime: json['breakTime'] ?? 0,
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'totalScore': totalScore,
      'level': level,
      'recommendationMessage': recommendationMessage,
      'studyTime': studyTime,
      'breakTime': breakTime,
    };
  }

  factory QuizResultModel.fromEntity(QuizResultEntity entity) {
    return QuizResultModel(
      totalScore: entity.totalScore,
      level: entity.level,
      recommendationMessage: entity.recommendationMessage,
      studyTime: entity.studyTime,
      breakTime: entity.breakTime,
    );
  }
  QuizResultEntity toEntity() {
    return QuizResultEntity(
      totalScore: totalScore,
      level: level,
      recommendationMessage: recommendationMessage,
      studyTime: studyTime,
      breakTime: breakTime,
    );
  }
}
