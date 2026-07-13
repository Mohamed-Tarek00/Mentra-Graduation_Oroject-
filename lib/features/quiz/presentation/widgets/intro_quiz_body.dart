import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:mentra/core/constant.dart';
import 'package:mentra/app/router/app_router_names.dart';
import 'package:mentra/core/utils/font_styles.dart';
import 'package:mentra/core/widgets/custom_button.dart';

class IntroQuizBody extends StatefulWidget {
  const IntroQuizBody({super.key});

  @override
  State<IntroQuizBody> createState() => _IntroQuizBodyState();
}

class _IntroQuizBodyState extends State<IntroQuizBody> {
 

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: primaryScreensPadding,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            'assets/logos/quiz_logo.png',
            height: 110.r,
            width: 110.r,
          ),
          SizedBox(height: 32.h),
          Text('Ready for your Quiz?', style: FontStyles.textStyle24),
          SizedBox(height: 8.h),
          Text(
            'You Will Answer 18 Questions',
            style: FontStyles.textStyle16.copyWith(color: textColor),
          ),
          SizedBox(height: 48.h),
          CustomButton(
            title: 'Start Quiz',
            onTap: () => context.go(AppRouterNames.quizView),
          ),
        ],
      ),
    );
  }
}
