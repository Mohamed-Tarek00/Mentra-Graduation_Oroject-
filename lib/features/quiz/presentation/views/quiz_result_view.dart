import 'package:flutter/material.dart';
import 'package:mentra/core/constant.dart';
import 'package:mentra/features/quiz/domain/entity/user_settings.dart';
import 'package:mentra/features/quiz/presentation/widgets/quiz_result_view_body.dart';

class QuizResultView extends StatelessWidget {
  const QuizResultView({super.key, required this.result});
  final QuizResultEntity result;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kScaffoldColor,
      body: SafeArea(child: QuizResultViewBody(result: result)),
    );
  }
}
