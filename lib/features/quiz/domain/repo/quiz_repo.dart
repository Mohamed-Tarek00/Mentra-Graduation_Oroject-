import 'package:dartz/dartz.dart';
import 'package:mentra/core/error/failure.dart';
import 'package:mentra/features/quiz/domain/entity/quiz_entity.dart';
import 'package:mentra/features/quiz/domain/entity/user_settings.dart';
import 'package:mentra/features/quiz/domain/entity/quiz_submission_entity.dart';

abstract class QuizRepo {
  Future<Either<Failure, QuizEntity>> getQuizQuestions();
  Future<Either<Failure, QuizResultEntity>> submitQuiz(
    QuizSubmissionEntity model,
  );
}
