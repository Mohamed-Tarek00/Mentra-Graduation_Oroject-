import 'package:mentra/core/constant.dart';
import 'package:mentra/core/utils/api_service.dart';
import 'package:mentra/features/quiz/data/models/quiz_model.dart';
import 'package:mentra/features/quiz/data/models/quiz_result_model.dart';
import 'package:mentra/features/quiz/data/models/quiz_submission%20_model.dart';

abstract class QuizDataSource {
  Future<QuizModel> getQuizQuestions();
  Future<QuizResultModel> submitQuiz(QuizSubmissionModel model);
}


class QuizDataSourceImpl implements QuizDataSource {
  final ApiService _apiService;

  QuizDataSourceImpl(this._apiService);

  @override
  Future<QuizModel> getQuizQuestions() async {
    final response = await _apiService.get(endPoint: 'Quiz/$quizId');

    return QuizModel.fromJson(response.data as Map<String, dynamic>);
  }

  @override
  Future<QuizResultModel> submitQuiz(QuizSubmissionModel model) async {
    final response = await _apiService.post(
      endPoint: 'Quiz/submit-quiz',
      data: model.toJson(),
    );

    return QuizResultModel.fromJson(response as Map<String, dynamic>);
  }
}
