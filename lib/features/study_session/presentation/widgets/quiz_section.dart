import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:mentra/app/router/app_router_names.dart';
import 'package:mentra/core/utils/font_styles.dart';
import 'package:mentra/core/widgets/custom_button.dart';
import 'package:mentra/features/study_session/domain/entities/quiz_question_entity.dart';
import 'package:skeletonizer/skeletonizer.dart';

class QuizSection extends StatelessWidget {
  final List<QuizQuestionEntity> quizQuestions;
  final bool isLoading;

  const QuizSection({
    super.key,
    required this.quizQuestions,
    required this.isLoading,
  });

  @override
  Widget build(BuildContext context) {
    final bool loading = isLoading && quizQuestions.isEmpty;
    final int estimatedMinutes = (quizQuestions.length * 0.5).ceil();

    final String displayText = loading
        ? '5 questions • ~3 min'
        : (quizQuestions.isEmpty
              ? 'Preparing your quiz...'
              : '${quizQuestions.length} questions • ~$estimatedMinutes min');

    return Column(
      children: [
        SizedBox(height: 8.h),
        Image.asset('assets/logos/quiz_logo.png', width: 45.w, height: 45.h),
        SizedBox(height: 16.h),
        Text('Quiz me', style: FontStyles.textStyle20),
        SizedBox(height: 16.h),
        Text(
          'Test your understanding in a quick and fun way',
          style: FontStyles.textStyle14,
          textAlign: TextAlign.center,
        ),
        SizedBox(height: 8.h),

        Skeletonizer(
          enabled: loading,
          child: Column(
            children: [
              Text(displayText, style: FontStyles.textStyle14),
              SizedBox(height: 24.h),
              CustomButton(
                title: 'Start quiz',
                onTap: quizQuestions.isEmpty || loading
                    ? null
                    : () => context.pushReplacement(
                        AppRouterNames.sessionQuizView,
                        extra: {
                          'quizQuestions': quizQuestions,
                          'quizDuration': estimatedMinutes,
                        },
                      ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
