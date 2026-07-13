import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mentra/app/di.dart';
import 'package:mentra/core/constant.dart';
import 'package:mentra/features/study_session/domain/entities/quiz_question_entity.dart';
import 'package:mentra/features/study_session/presentation/cubits/timer_cubit/timer_cubit.dart';
import 'package:mentra/features/study_session/presentation/widgets/session_quiz_view_body.dart';

class SessionQuizView extends StatelessWidget {
  const SessionQuizView({
    super.key,
    required this.quizQuestions,
    required this.quizDuration,
  });
  final List<QuizQuestionEntity> quizQuestions;
  final int quizDuration;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<TimerCubit>(),
      child: Scaffold(
        backgroundColor: kScaffoldColor,
        body: SafeArea(
          child: SessionQuizViewBody(
            quizQuestions: quizQuestions,
            quizDuration: quizDuration,
          ),
        ),
      ),
    );
  }
}
