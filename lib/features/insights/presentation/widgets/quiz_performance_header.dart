import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mentra/core/utils/font_styles.dart';

class QuizPerformanceHeader extends StatelessWidget {
  const QuizPerformanceHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Column(
          children: [
            Text('Quiz Performance', style: FontStyles.textStyle20),
            Text(
              'Score summary and accuracy',
              style: FontStyles.textStyle12.copyWith(color: Color(0xff3C4A42)),
            ),
          ],
        ),
        Spacer(),
        Container(
          padding: EdgeInsets.symmetric(vertical: 4.h, horizontal: 8.w),
          decoration: BoxDecoration(
            color: Color(0xff10B981).withOpacity(.10),
            borderRadius: BorderRadius.circular(16.r),
          ),
          child: Text(
            '+15% vs last week',
            style: FontStyles.textStyle12.copyWith(color: Color(0xff10B981)),
          ),
        ),
      ],
    );
  }
}
