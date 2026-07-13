import 'package:dartz/dartz.dart';
import 'package:mentra/core/error/failure.dart';
import 'package:mentra/features/study_session/domain/entities/study_session_event.dart';

abstract class StudySessionRepo {
  Future<Either<Failure, Stream<StudySessionEvent>>> getDocumentStream(int documentId);
}


