import 'package:equatable/equatable.dart';
import 'package:mentra/features/quiz/domain/entity/question_entity.dart';

class QuizEntity extends Equatable {
  final int id;
  final String title;
  final List<QuestionEntity> questions;

  const QuizEntity({
    required this.id,
    required this.title,
    required this.questions,
  });

  @override
  List<Object?> get props => [id, title, questions];
}
