import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mentra/core/constant.dart';
import 'package:mentra/core/utils/font_styles.dart';

class QuizProgressBar extends StatelessWidget {
  const QuizProgressBar({
    super.key,
    required this.correctAnswers,
    required this.wrongAnswers,
  });

  final int correctAnswers;
  final int wrongAnswers;

  @override
  Widget build(BuildContext context) {
    final total = correctAnswers + wrongAnswers;
    final correctRatio = total == 0 ? 0.0 : correctAnswers / total;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Success Ratio',
              style: FontStyles.textStyle14.copyWith(
                color: const Color(0xff404043).withOpacity(.8),
                fontWeight: FontWeight.w400,
              ),
            ),

            Text(
              '${(correctRatio * 100).toStringAsFixed(0)}% Correct',
              style: FontStyles.textStyle14.copyWith(
                color: textColor,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),

        SizedBox(height: 8.h),

        ClipRRect(
          borderRadius: BorderRadius.circular(999),
          child: SizedBox(
            width: double.infinity,
            height: 16.h,
            child: Stack(
              children: [
                Container(color: const Color(0xffE83A3A)),

                FractionallySizedBox(
                  alignment: Alignment.centerLeft,
                  widthFactor: correctRatio,
                  child: Container(color: const Color(0xff10B981)),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
