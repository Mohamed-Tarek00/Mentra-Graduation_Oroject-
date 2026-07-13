import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:mentra/features/study_session/domain/entities/quiz_question_entity.dart';
import 'package:mentra/features/study_session/domain/entities/study_session_event.dart';
import 'package:mentra/features/study_session/domain/usecases/document_stream_usecase.dart';

part 'document_state.dart';

class DocumentCubit extends Cubit<DocumentState> {
  final DocumentStreamUsecase _documentStreamUsecase;
  StreamSubscription? _streamSubscription;

  String _summaryText = "";
  List<String> _highlights = [];
  List<QuizQuestionEntity> _quizQuestions = [];

  DocumentCubit(this._documentStreamUsecase) : super(DocumentInitial());

  Future<void> fetchDocumentData(int documentId) async {
    emit(DocumentLoading());

    _summaryText = "";
    _highlights = [];
    _quizQuestions = [];

    final result = await _documentStreamUsecase(documentId);

    result.fold((failure) => emit(DocumentError(failure.errorMessage)), (
      stream,
    ) {
      _streamSubscription?.cancel();

      emit(
        DocumentDataState(
          summary: _summaryText,
          highlights: _highlights,
          quizQuestions: _quizQuestions,
        ),
      );

      _streamSubscription = stream.listen(
        (event) {
          final currentState = state;
          if (currentState is! DocumentDataState) return;

          switch (event) {
            case SummaryDeltaEvent():
              _summaryText += event.text;
              emit(currentState.copyWith(summary: _summaryText));
              break;

            case HighlightsEvent():
              _highlights = event.highlights;
              emit(currentState.copyWith(highlights: _highlights));
              break;

            case QuizEvent():
              _quizQuestions = event.questions;
              emit(currentState.copyWith(quizQuestions: _quizQuestions));
              break;

            case MetadataEvent():
            case ChunkDoneEvent():
              break;
          }
        },
        onError: (error) => emit(DocumentError(error.toString())),
        onDone: () {
          if (state is DocumentDataState) {
            emit((state as DocumentDataState).copyWith(isStreaming: false));
          }
        },
      );
    });
  }

  void stopStreaming() {
    _streamSubscription?.cancel();
  }

  @override
  Future<void> close() {
    _streamSubscription?.cancel();
    return super.close();
  }
}
