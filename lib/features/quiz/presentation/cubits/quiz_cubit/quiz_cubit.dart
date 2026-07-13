import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:mentra/core/utils/app_preferences.dart';
import 'package:mentra/features/quiz/domain/entity/quiz_entity.dart';
import 'package:mentra/features/quiz/domain/entity/user_settings.dart';
import 'package:mentra/features/quiz/domain/entity/quiz_answer_entity.dart';
import 'package:mentra/features/quiz/domain/entity/quiz_submission_entity.dart';
import 'package:mentra/features/quiz/domain/usecase/quiz_usecase.dart';
import 'package:mentra/features/quiz/domain/usecase/quiz_result_usecase.dart';

part 'quiz_state.dart';

class QuizCubit extends Cubit<QuizState> {
  QuizCubit(this.quizUseCase, this.quizResultUseCase, this.appPreferences)
    : super(QuizInitial());

  final QuizUsecase quizUseCase;
  final QuizResultUseCase quizResultUseCase;
  final AppPreferences appPreferences;

  Future<void> loadQuiz() async {
    emit(QuizLoading());

    final result = await quizUseCase.call();

    result.fold(
      (failure) => emit(QuizFailure(failure.errorMessage)),
      (quiz) => emit(QuizLoaded(quiz: quiz, currentIndex: 0, answers: {})),
    );
  }

  void selectAnswer(int answerIndex) {
    final state = this.state;

    if (state is! QuizLoaded) return;

    final question = state.quiz.questions[state.currentIndex];
    final selectedAnswerId = question.answers[answerIndex].id;

    final updated = Map<int, int>.from(state.answers);
    updated[question.id] = selectedAnswerId;

    emit(
      QuizLoaded(
        quiz: state.quiz,
        currentIndex: state.currentIndex,
        answers: updated,
      ),
    );
  }

  void nextQuestion() {
    final state = this.state;

    if (state is! QuizLoaded) return;

    final isLast = state.currentIndex == state.quiz.questions.length - 1;

    if (isLast) {
      submitQuiz(state);
      return;
    }

    emit(
      QuizLoaded(
        quiz: state.quiz,
        currentIndex: state.currentIndex + 1,
        answers: state.answers,
      ),
    );
  }

  void previousQuestion() {
    final state = this.state;

    if (state is! QuizLoaded) return;

    if (state.currentIndex == 0) return;

    emit(
      QuizLoaded(
        quiz: state.quiz,
        currentIndex: state.currentIndex - 1,
        answers: state.answers,
      ),
    );
  }

  Future<void> submitQuiz(QuizLoaded state) async {
    emit(QuizSubmitting());

    final submission = QuizSubmissionEntity(
      quizId: state.quiz.id,
      answers: state.answers.entries.map((e) {
        return QuizAnswerEntity(questionId: e.key, selectedAnswerId: e.value);
      }).toList(),
    );

    final result = await quizResultUseCase.call(submission);

    result.fold(
      (failure) {
        emit(QuizFailure(failure.errorMessage));
      },
      (quizResult) async {
        emit(QuizResultLoaded(result: quizResult));
      },
    );
  }

  int? getSelectedAnswerId(QuizLoaded state) {
    final questionId = state.quiz.questions[state.currentIndex].id;
    return state.answers[questionId];
  }
}
