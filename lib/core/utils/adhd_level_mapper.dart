
import 'package:mentra/features/quiz/domain/entity/adhd_level.dart';

AdhdLevel mapLevel(String level) {
  switch (level.toLowerCase()) {
    case 'mild adhd':
      return AdhdLevel.mild;

    case 'moderate adhd':
      return AdhdLevel.moderate;

    case 'severe adhd':
      return AdhdLevel.severe;

    default:
      return AdhdLevel.unknown;
  }
}
