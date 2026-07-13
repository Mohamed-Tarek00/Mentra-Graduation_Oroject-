import 'package:equatable/equatable.dart';
import 'package:mentra/features/quiz/domain/entity/answer_entity.dart';

class QuestionEntity extends Equatable {
  final int id;
  final String text;
  final List<AnswerEntity> answers;

  const QuestionEntity({
    required this.id,
    required this.text,
    required this.answers,
  });

  @override
  List<Object?> get props => [id, text, answers];
}
