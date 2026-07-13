import 'package:mentra/features/quiz/domain/entity/adhd_level.dart';
import 'package:mentra/features/quiz/presentation/utils/recommendation_data.dart';

RecommendationData getRecommendations(AdhdLevel level) {
  switch (level) {
    case AdhdLevel.mild:
      return const RecommendationData(
        items: ["Try 25-minute focus sessions", "Keep a daily routine tracker"],
      );

    case AdhdLevel.moderate:
      return const RecommendationData(
        items: [
          "Break tasks into smaller steps",
          "Use timers for focus blocks",
          "Reduce distractions during work",
        ],
      );

    case AdhdLevel.severe:
      return const RecommendationData(
        items: [
          "Start with 10-minute focus blocks",
          "Consider talking to a professional",
          "Use visual reminders and checklists",
        ],
      );

    default:
      return const RecommendationData(items: []);
  }
}
