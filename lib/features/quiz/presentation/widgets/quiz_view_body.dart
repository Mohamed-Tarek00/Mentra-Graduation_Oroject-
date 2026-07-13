import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:mentra/app/app_cubit/app_cubit.dart';
import 'package:mentra/app/router/app_router_names.dart';
import 'package:mentra/core/utils/font_styles.dart';
import 'package:mentra/core/widgets/snack_bar_helper.dart';
import 'package:mentra/features/quiz/mapper/quiz_to_settings_mapper.dart';
import 'package:mentra/features/quiz/presentation/cubits/quiz_cubit/quiz_cubit.dart';
import 'package:mentra/features/quiz/presentation/widgets/answer_options.dart';
import 'package:mentra/features/quiz/presentation/widgets/quiz_actions.dart';
import 'package:mentra/features/quiz/presentation/widgets/quiz_header.dart';

class QuizViewBody extends StatelessWidget {
  const QuizViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<QuizCubit, QuizState>(
      listener: (context, state) async {
        if (state is QuizResultLoaded) {
          final settings = QuizToSettingsMapper.map(state.result);

          await context.read<AppCubit>().updateUserSettings(settings);

          context.go(AppRouterNames.quizResult, extra: state.result);
        }

        if (state is QuizFailure) {
          SnackBarHelper.showFailure(context, message: state.message);
        }
      },
      builder: (context, state) {
        if (state is QuizLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state is QuizSubmitting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state is QuizLoaded) {
          final quiz = state.quiz;
          final question = quiz.questions[state.currentIndex];
          final selectedAnswerId = state.answers[question.id];

          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  QuizHeader(
                    current: state.currentIndex + 1,
                    total: quiz.questions.length,
                  ),

                  SizedBox(height: 24.h),

                  Text(
                    question.text,
                    style: FontStyles.textStyle16.copyWith(
                      fontWeight: FontWeight.w500,
                    ),
                  ),

                  SizedBox(height: 24.h),

                  ...List.generate(question.answers.length, (index) {
                    final answer = question.answers[index];

                    return AnswerOption(
                      text: answer.text,
                      isSelected: selectedAnswerId == answer.id,
                      onTap: () {
                        context.read<QuizCubit>().selectAnswer(index);
                      },
                    );
                  }),
                  SizedBox(height: 24.h),
                  QuizActions(
                    isNextEnabled: selectedAnswerId != null,
                    onNext: () {
                      context.read<QuizCubit>().nextQuestion();
                    },
                    onBack: () {
                      context.read<QuizCubit>().previousQuestion();
                    },
                    firstQuestion: state.currentIndex == 0,
                    lastQuestion:
                        state.currentIndex == quiz.questions.length - 1,
                  ),
                ],
              ),
            ),
          );
        }
        return const Center(child: Text("No state found"));
      },
    );
  }
}
