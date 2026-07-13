import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mentra/core/constant.dart';
import 'package:mentra/core/utils/font_styles.dart';

class QuizResultItem extends StatelessWidget {
  const QuizResultItem({super.key, required this.isCorrect, required this.answers});
  final bool isCorrect;
  final int answers;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 16.r,
          height: 16.r,
          decoration: BoxDecoration(
            color: isCorrect? Color(0xff10B981) : Color(0xffE83A3A),
            shape: BoxShape.circle,
          ),
        ),
        SizedBox(width: 8.w),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              isCorrect ? 'Correct' : 'Wrong',
              style: FontStyles.textStyle14.copyWith(
                fontWeight: FontWeight.w400,
              ),
            ),
            SizedBox(height: 4.h),
            Text(
              answers.toString(),
              style: FontStyles.textStyle16.copyWith(
                fontWeight: FontWeight.w600,
                color: textColor,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
