import 'package:dartz/dartz.dart';
import 'package:mentra/core/error/failure.dart';
import 'package:mentra/features/quiz/domain/entity/user_settings.dart';
import 'package:mentra/features/quiz/domain/entity/quiz_submission_entity.dart';
import 'package:mentra/features/quiz/domain/repo/quiz_repo.dart';

class QuizResultUseCase {
  final QuizRepo repo;

  QuizResultUseCase(this.repo);

  Future<Either<Failure, QuizResultEntity>> call(
    QuizSubmissionEntity submission,
  ) async {
    return await repo.submitQuiz(submission);
  }
}
