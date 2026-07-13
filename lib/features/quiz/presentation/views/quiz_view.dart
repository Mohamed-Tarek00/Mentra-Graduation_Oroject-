import 'package:flutter/material.dart';
import 'package:mentra/core/constant.dart';
import 'package:mentra/features/quiz/presentation/widgets/quiz_view_body.dart';

class QuizView extends StatelessWidget {
  const QuizView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kScaffoldColor,
      body: SafeArea(child: QuizViewBody()),
    );
  }
}
