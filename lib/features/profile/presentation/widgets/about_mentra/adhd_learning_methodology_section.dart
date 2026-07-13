import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mentra/core/constant.dart';
import 'package:mentra/core/utils/font_styles.dart';

class LearningMethodologySection extends StatelessWidget {
  const LearningMethodologySection({super.key});
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'ADHD Learning Methodology',
          style: FontStyles.textStyle16.copyWith(
            fontWeight: FontWeight.w500,
            color: textColor,
          ),
        ),
        SizedBox(height: 8.h),
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(16.r),
          decoration: BoxDecoration(
            border: Border.all(color: strokeColor),
            borderRadius: BorderRadius.circular(16.r),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildBulletPoint(
                'Chunking',
                'breaking content into manageable pieces',
              ),
              SizedBox(height: 12.h),
              _buildBulletPoint(
                'Active recall',
                'quiz-based reinforcement over passive reading',
              ),
              SizedBox(height: 12.h),
              _buildBulletPoint(
                'Spaced repetition',
                'reviewing at optimal intervals',
              ),
              SizedBox(height: 12.h),
              _buildBulletPoint(
                'Reward systems',
                'celebrating small wins for motivation',
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildBulletPoint(String title, String description) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          margin: EdgeInsets.only(top: 11.h),
          width: 6.5.r,
          height: 6.5.r,
          decoration: BoxDecoration(
            color: kPrimaryColor,
            shape: BoxShape.circle,
          ),
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: RichText(
            text: TextSpan(
              style: FontStyles.textStyle12.copyWith(
                color: darkGrey,
                height: 1.5,
              ),
              children: [
                TextSpan(
                  text: '$title — ',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                TextSpan(
                  text: description,
                  style: FontStyles.textStyle12.copyWith(color: darkGrey),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
