import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mentra/core/utils/font_styles.dart';

class QuizHeader extends StatelessWidget {
  final int current;
  final int total;

  const QuizHeader({super.key, required this.current, required this.total});

  @override
  Widget build(BuildContext context) {
    double progress = current / total;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text('Question $current of $total', style: FontStyles.textStyle24),
        SizedBox(height: 16.h),
        LinearProgressIndicator(
          value: progress,
          minHeight: 10.h,
          borderRadius: BorderRadius.circular(16.r),
          color: const Color(0xff5690D1),
        ),
        SizedBox(height: 8.h),
        Align(
          alignment: Alignment.centerRight,
          child: Text("You're doing great", style: FontStyles.textStyle10),
        ),
      ],
    );
  }
}
