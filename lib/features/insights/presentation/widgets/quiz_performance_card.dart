import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mentra/features/insights/presentation/widgets/quiz_progress_bar.dart';
import 'package:mentra/features/insights/presentation/widgets/quiz_result_item.dart';

class QuizPerformanceCard extends StatelessWidget {
  const QuizPerformanceCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.15),
            blurRadius: 20,
            spreadRadius: -5,
          ),
        ],
      ),
      child: Column(
        children: [
          QuizProgressBar(correctAnswers: 148, wrongAnswers: 50),
          SizedBox(height: 16.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              QuizResultItem(isCorrect: true, answers: 148),
              QuizResultItem(isCorrect: false, answers: 22),
            ],
          ),
        ],
      ),
    );
  }
}
