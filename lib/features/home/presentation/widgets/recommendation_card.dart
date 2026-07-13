import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mentra/core/utils/font_styles.dart';
import 'package:mentra/core/utils/style_helper.dart';

class RecommendationCard extends StatelessWidget {
  const RecommendationCard({
    super.key,
    required this.studyTime,
    required this.adhdLevel,
  });

  final int? studyTime;
  final String? adhdLevel;

  @override
  Widget build(BuildContext context) {
    final style = AdhdLevelStyles.fromLevel(adhdLevel);
    return Container(
      width: double.infinity,
      height: 90.h,
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: style.backgroundColor,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: style.borderColor, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'We\'ll use a ${studyTime ?? 0} min session for this file',
            style: FontStyles.textStyle12.copyWith(color: style.textColor),
          ),

          SizedBox(height: 8.h),

          Container(
            padding: EdgeInsets.symmetric(vertical: 5.h, horizontal: 37.w),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(40.r),
              color: style.badgeColor,
            ),
            child: Text(
              adhdLevel ?? 'Unknown',
              style: FontStyles.textStyle16.copyWith(color: style.textColor),
            ),
          ),
        ],
      ),
    );
  }
}
