import 'package:flutter/material.dart';
import 'package:mentra/core/constant.dart';
import 'package:mentra/features/quiz/presentation/widgets/intro_quiz_body.dart';

class IntroQuizView extends StatelessWidget {
  const IntroQuizView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(backgroundColor: kScaffoldColor, body: IntroQuizBody());
  }
}
