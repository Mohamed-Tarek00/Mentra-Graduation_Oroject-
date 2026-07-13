part of 'document_cubit.dart';

abstract class DocumentState extends Equatable {
  @override
  List<Object> get props => [];
}

class DocumentInitial extends DocumentState {}

class DocumentLoading extends DocumentState {}

class DocumentDataState extends DocumentState {
  final String summary;
  final List<String> highlights;
  final List<QuizQuestionEntity> quizQuestions;
  final bool isStreaming; 

  DocumentDataState({
    required this.summary,
    required this.highlights,
    required this.quizQuestions,
    this.isStreaming = true,
  });

  DocumentDataState copyWith({
    String? summary,
    List<String>? highlights,
    List<QuizQuestionEntity>? quizQuestions,
    bool? isStreaming,
  }) {
    return DocumentDataState(
      summary: summary ?? this.summary,
      highlights: highlights ?? this.highlights,
      quizQuestions: quizQuestions ?? this.quizQuestions,
      isStreaming: isStreaming ?? this.isStreaming,
    );
  }

  @override
  List<Object> get props => [summary, highlights, quizQuestions, isStreaming];
}

class DocumentError extends DocumentState {
  final String message;
  DocumentError(this.message);
  @override
  List<Object> get props => [message];
}
