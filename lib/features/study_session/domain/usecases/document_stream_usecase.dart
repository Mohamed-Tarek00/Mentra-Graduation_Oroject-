import 'package:dartz/dartz.dart';
import 'package:mentra/core/error/failure.dart';
import 'package:mentra/features/study_session/domain/entities/study_session_event.dart';
import 'package:mentra/features/study_session/domain/repo/study_session_repo.dart';

class DocumentStreamUsecase {
  final StudySessionRepo sessionRepo;

  DocumentStreamUsecase(this.sessionRepo);

  Future<Either<Failure, Stream<StudySessionEvent>>> call(
    int documentId,
  ) async {
    return sessionRepo.getDocumentStream(documentId);
  }
}
