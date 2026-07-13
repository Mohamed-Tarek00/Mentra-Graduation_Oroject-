import 'package:dartz/dartz.dart';
import 'package:mentra/core/error/failure.dart';
import 'package:mentra/core/utils/handle_request.dart';
import 'package:mentra/features/quiz/data/data_sources/quiz_data_source.dart';
import 'package:mentra/features/quiz/data/models/quiz_submission%20_model.dart';
import 'package:mentra/features/quiz/domain/entity/quiz_entity.dart';
import 'package:mentra/features/quiz/domain/entity/user_settings.dart';
import 'package:mentra/features/quiz/domain/entity/quiz_submission_entity.dart';
import 'package:mentra/features/quiz/domain/repo/quiz_repo.dart';

class QuizRepoImpl implements QuizRepo {
  final QuizDataSource _quizDataSource;

  QuizRepoImpl(this._quizDataSource);

  @override
  Future<Either<Failure, QuizEntity>> getQuizQuestions() {
    return handleRequest<QuizEntity>(
      request: () async {
        final responseModel = await _quizDataSource.getQuizQuestions();

        return responseModel.toEntity();
      },
    );
  }

  @override
  Future<Either<Failure, QuizResultEntity>> submitQuiz(
    QuizSubmissionEntity entity,
  ) {
    return handleRequest<QuizResultEntity>(
      request: () async {
        final model = QuizSubmissionModel.fromEntity(entity);

        final response = await _quizDataSource.submitQuiz(model);

        return response.toEntity();
      },
    );
  }
}
