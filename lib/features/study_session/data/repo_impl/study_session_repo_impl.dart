import 'package:dartz/dartz.dart';
import 'package:mentra/core/error/failure.dart';
import 'package:mentra/core/utils/handle_request.dart';
import 'package:mentra/features/study_session/data/data_source/study_session_data_source.dart';
import 'package:mentra/features/study_session/domain/entities/study_session_event.dart';
import 'package:mentra/features/study_session/domain/repo/study_session_repo.dart';

class StudySessionRepoImpl implements StudySessionRepo {
  final StudySessionDataSource _documentDataSource;
  StudySessionRepoImpl(this._documentDataSource);
  @override
  Future<Either<Failure, Stream<StudySessionEvent>>> getDocumentStream(
    int documentId,
  ) async {
    return handleRequest<Stream<StudySessionEvent>>(
      request: () async {
        return await _documentDataSource.getDocumentStream(documentId);
      },
    );
  }
}
