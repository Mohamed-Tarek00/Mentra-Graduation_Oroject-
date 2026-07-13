import 'package:mentra/features/study_session/domain/entities/quiz_question_entity.dart';

sealed class StudySessionEvent {}

class SummaryDeltaEvent extends StudySessionEvent {
  final int index;
  final String text;
  SummaryDeltaEvent(this.index, this.text);
}

class HighlightsEvent extends StudySessionEvent {
  final List<String> highlights;
  HighlightsEvent(this.highlights);
}

class QuizEvent extends StudySessionEvent {
  final List<QuizQuestionEntity> questions;
  QuizEvent(this.questions);
}

class MetadataEvent extends StudySessionEvent {
  final int chunksCount;
  MetadataEvent(this.chunksCount);
}

class ChunkDoneEvent extends StudySessionEvent {
  final int index;
  ChunkDoneEvent(this.index);
}
