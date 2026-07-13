import 'package:dartz/dartz.dart';
import 'package:mentra/core/error/failure.dart';
import 'package:mentra/features/quiz/domain/entity/quiz_entity.dart';
import 'package:mentra/features/quiz/domain/repo/quiz_repo.dart';

class QuizUsecase {
  final QuizRepo quizRepo;

  QuizUsecase({required this.quizRepo});

  Future<Either<Failure, QuizEntity>> call() async {
    return quizRepo.getQuizQuestions();
  }
}
