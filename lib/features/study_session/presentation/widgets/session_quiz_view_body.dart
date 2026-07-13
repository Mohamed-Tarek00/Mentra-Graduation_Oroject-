import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mentra/core/constant.dart';
import 'package:mentra/core/utils/font_styles.dart';
import 'package:mentra/core/widgets/custom_button.dart';
import 'package:mentra/features/study_session/domain/entities/quiz_question_entity.dart';
import 'package:mentra/features/study_session/presentation/cubits/timer_cubit/timer_cubit.dart';
import 'package:mentra/features/study_session/presentation/widgets/answer_widget.dart';
import 'package:mentra/features/study_session/presentation/widgets/show_quiz_result_dialog.dart';
import 'package:mentra/features/study_session/presentation/widgets/study_timer.dart';

class SessionQuizViewBody extends StatefulWidget {
  final List<QuizQuestionEntity> quizQuestions;
  final int quizDuration;

  const SessionQuizViewBody({
    super.key,
    required this.quizQuestions,
    required this.quizDuration,
  });

  @override
  State<SessionQuizViewBody> createState() => _SessionQuizViewBodyState();
}

class _SessionQuizViewBodyState extends State<SessionQuizViewBody> {
  int currentIndex = 0;
  int? selectedAnswerIndex;
  int score = 0;

  @override
  void initState() {
    super.initState();
    context.read<TimerCubit>().init(widget.quizDuration);
    context.read<TimerCubit>().start();
  }

  void _submitAnswer() {
    if (selectedAnswerIndex == null) return;

    final isCorrect =
        widget.quizQuestions[currentIndex].correctAnswerIndex ==
        selectedAnswerIndex;
    if (isCorrect) {
      score++; 
    }

    if (currentIndex < widget.quizQuestions.length - 1) {
      setState(() {
        currentIndex++;
        selectedAnswerIndex = null;
      });
    } else {
      context.read<TimerCubit>().pause();

      showQuizResultDialog(
        context,
        score: score,
        length: widget.quizQuestions.length,
      );
    }
  }

  void _showEndConfirmationDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
        ),
        title: Text(
          'End Quiz',
          style: FontStyles.textStyle16.copyWith(fontWeight: FontWeight.w600),
        ),
        content: Text(
          'Are you sure you want to end the quiz?',
          style: FontStyles.textStyle14,
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context); 
            },
            child: Text(
              'Cancel',
              style: FontStyles.textStyle14.copyWith(color: Colors.grey),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context); 
              context.read<TimerCubit>().pause();
              showQuizResultDialog(
                context,
                score: score,
                length: widget.quizQuestions.length,
              );
            },
            child: Text(
              'OK',
              style: FontStyles.textStyle14.copyWith(color: kPrimaryColor),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (widget.quizQuestions.isEmpty) {
      return const Center(child: Text('No questions available.'));
    }

    final question = widget.quizQuestions[currentIndex];
    final progress = (currentIndex + 1) / widget.quizQuestions.length;

    return BlocListener<TimerCubit, TimerState>(
      listenWhen: (previous, current) =>
          previous.remainingSeconds != current.remainingSeconds ||
          previous.isRunning != current.isRunning,
      listener: (context, state) {
        if (state.remainingSeconds == 0 && !state.isRunning) {
          showQuizResultDialog(
            context,
            score: score,
            length: widget.quizQuestions.length,
          );
        }
      },
      child: Padding(
        padding: primaryScreensPadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Question ${currentIndex + 1} of ${widget.quizQuestions.length}',
              style: FontStyles.textStyle14.copyWith(
                color: kPrimaryColor,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(height: 8.h),
            LinearProgressIndicator(
              value: progress,
              backgroundColor: const Color(0xffE7E7E7),
              color: kPrimaryColor,
              minHeight: 12.h,
              borderRadius: BorderRadius.circular(16.r),
            ),
            SizedBox(height: 24.h),
            Text(
              question.question,
              style: FontStyles.textStyle16.copyWith(
                fontWeight: FontWeight.w600,
                color: textColor,
                height: 1.4,
              ),
            ),
            SizedBox(height: 24.h),
            Expanded(
              child: ListView.separated(
                itemCount: question.options.length,
                separatorBuilder: (context, index) => SizedBox(height: 16.h),
                itemBuilder: (context, index) {
                  final option = question.options[index];
                  final isSelected = selectedAnswerIndex == index;
                  return AnswerWidget(
                    isSelected: isSelected,
                    option: option,
                    onTap: () {
                      setState(() {
                        selectedAnswerIndex = index;
                      });
                    },
                  );
                },
              ),
            ),
            SizedBox(height: 16.h),
            CustomButton(
              title: 'Submit Answer',
              onTap: selectedAnswerIndex == null ? null : _submitAnswer,
            ),
            SizedBox(height: 24.h),
            BlocBuilder<TimerCubit, TimerState>(
              builder: (context, timerState) {
                return StudyTimer(
                  time: timerState.formattedTime,
                  progress: timerState.totalSeconds == 0
                      ? 0
                      : timerState.progress,
                  isRunning: timerState.isRunning,
                  onPause: () => context.read<TimerCubit>().toggle(),
                  onRestart: () => context.read<TimerCubit>().restart(),
                  onEnd: _showEndConfirmationDialog,
                );
              },
            ),
            SafeArea(top: false, child: SizedBox(height: 8.h)),
          ],
        ),
      ),
    );
  }
}
