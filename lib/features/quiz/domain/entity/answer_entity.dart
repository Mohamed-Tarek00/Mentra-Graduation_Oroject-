import 'package:equatable/equatable.dart';

class AnswerEntity extends Equatable {
  final int id;
  final String text;
  final int score;

  const AnswerEntity({
    required this.id,
    required this.text,
    required this.score,
  });

  @override
  List<Object?> get props => [id, text, score];
}
