import 'package:mentra/features/quiz/domain/entity/user_settings.dart';
import 'package:mentra/features/user_settings/domain/entities/user_settings_entity.dart';

class QuizToSettingsMapper {
  static UserSettingsEntity map(QuizResultEntity result) {
    return UserSettingsEntity(
      totalScore: result.totalScore,
      level: result.level,
      recommendationMessage: result.recommendationMessage,
      studyTime: result.studyTime,
      breakTime: result.breakTime,
    );
  }
}
