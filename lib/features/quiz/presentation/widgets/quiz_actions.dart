import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:mentra/core/constant.dart';
import 'package:mentra/core/utils/font_styles.dart';
import 'package:mentra/core/widgets/custom_button.dart';

class QuizActions extends StatelessWidget {
  final bool isNextEnabled;
  final VoidCallback onNext;
  final VoidCallback onBack;
  final bool firstQuestion;
  final bool lastQuestion;

  const QuizActions({
    super.key,
    required this.isNextEnabled,
    required this.onNext,
    required this.onBack,
    required this.firstQuestion,
    required this.lastQuestion,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        if (!firstQuestion)
          Expanded(
            child: CustomButton(
              onTap: onBack,
              buttonColor: Colors.transparent,
              title: '',
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SvgPicture.asset('assets/icons/back.svg'),
                  SizedBox(width: 8.w),
                  Text(
                    'Back',
                    style: FontStyles.textStyle22.copyWith(color: textColor),
                  ),
                ],
              ),
            ),
          ),

        SizedBox(width: 24.w),

        Expanded(
          child: CustomButton(
            onTap: isNextEnabled ? onNext : null,
            buttonColor: isNextEnabled
                ? kPrimaryColor
                : kPrimaryColor.withOpacity(.5),
            title: '',
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  !lastQuestion ? 'Next' : 'finish',
                  style: FontStyles.textStyle22.copyWith(
                    color: const Color(0xffFDFDFD),
                  ),
                ),
                SizedBox(width: 8.w),
                SvgPicture.asset('assets/icons/next.svg'),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
