import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:mentra/core/utils/api_service.dart';
import 'package:mentra/features/study_session/data/models/quiz_question_model.dart';
import 'package:mentra/features/study_session/domain/entities/study_session_event.dart';

abstract class StudySessionDataSource {
  Future<Stream<StudySessionEvent>> getDocumentStream(int documentId);
}

class StudySessionDataSourceImpl implements StudySessionDataSource {
  final ApiService _apiService;

  StudySessionDataSourceImpl(this._apiService);

  @override
  Future<Stream<StudySessionEvent>> getDocumentStream(int documentId) async {
    final response = await _apiService.getStream(
      endPoint: 'Document/summary/stream/$documentId',
      options: Options(
        responseType: ResponseType.stream,
        headers: {'Accept': 'text/event-stream'},
      ),
    );

    final stream = response.data!.stream
        .cast<List<int>>()
        .transform(utf8.decoder)
        .transform(const LineSplitter());

    return _parseStream(stream);
  }

   Stream<StudySessionEvent> _parseStream(Stream<String> stream) async* {
    String currentEvent = '';

    await for (final line in stream) {
      if (line.isEmpty) continue;

      if (line.startsWith('event: ')) {
        currentEvent = line.substring(7).trim();
      } else if (line.startsWith('data: ')) {
        final dataString = line.substring(6).trim();
        if (dataString.isEmpty) continue;

        try {
          final json = jsonDecode(dataString);

          switch (currentEvent) {
            case 'metadata':
              yield MetadataEvent(json['chunks_count'] ?? 0);
              break;
            case 'summary_delta':
              yield SummaryDeltaEvent(json['index'] ?? 0, json['text'] ?? '');
              break;
            case 'chunk_done':
              yield ChunkDoneEvent(json['index'] ?? 0);
              break;
            case 'final_highlights':
              final highlights = List<String>.from(json['highlights'] ?? []);
              yield HighlightsEvent(highlights);
              break;
            case 'final_quiz':
              final quizList = (json['final_quiz'] as List)
                  .map((e) => QuizQuestionModel.fromJson(e).toEntity())
                  .toList();
              yield QuizEvent(quizList);
              break;
          }
        } catch (e) {
          print('❌ ======= Parsing Error =======');
          print('Event: $currentEvent');
          print('Error: $e');
          print('Data String: $dataString');
          print('=================================');
        }
      }
    }
  }
}
