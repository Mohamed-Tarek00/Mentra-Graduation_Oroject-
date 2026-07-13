import 'package:equatable/equatable.dart';

class UserSettingsEntity extends Equatable {
  final int totalScore;
  final String level;
  final String recommendationMessage;
  final int studyTime;
  final int breakTime;

  const UserSettingsEntity({
    required this.totalScore,
    required this.level,
    required this.recommendationMessage,
    required this.studyTime,
    required this.breakTime,
  });

  @override
  List<Object?> get props => [
    totalScore,
    level,
    recommendationMessage,
    studyTime,
    breakTime,
  ];
}
