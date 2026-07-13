import '../../domain/entities/user_settings_entity.dart';

class UserSettingsModel {
  final int totalScore;
  final String level;
  final String recommendationMessage;
  final int studyTime;
  final int breakTime;

  const UserSettingsModel({
    required this.totalScore,
    required this.level,
    required this.recommendationMessage,
    required this.studyTime,
    required this.breakTime,
  });

  factory UserSettingsModel.fromJson(Map<String, dynamic> json) {
    return UserSettingsModel(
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

  UserSettingsEntity toEntity() {
    return UserSettingsEntity(
      totalScore: totalScore,
      level: level,
      recommendationMessage: recommendationMessage,
      studyTime: studyTime,
      breakTime: breakTime,
    );
  }

  /// Entity → Model
  factory UserSettingsModel.fromEntity(UserSettingsEntity entity) {
    return UserSettingsModel(
      totalScore: entity.totalScore,
      level: entity.level,
      recommendationMessage: entity.recommendationMessage,
      studyTime: entity.studyTime,
      breakTime: entity.breakTime,
    );
  }
}
