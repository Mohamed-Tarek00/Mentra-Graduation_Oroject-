import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mentra/core/utils/font_styles.dart';
import 'package:mentra/features/quiz/domain/entity/adhd_level.dart';
import 'package:mentra/features/quiz/presentation/utils/adhd_level_ui_mapper.dart';

class AdhdLevelSection extends StatelessWidget {
  const AdhdLevelSection({super.key, required this.level, required this.message});

  final AdhdLevel level;
  final String message;

  @override
  Widget build(BuildContext context) {
    final config = getLevelConfig(level);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 24.h),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24.r),
        border: Border.all(color: config.color),
        color: config.backgroundColor,
      ),
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 25.w, vertical: 9.h),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(40.r),
              color: config.color,
            ),
            child: Text(
              config.title,
              style: FontStyles.textStyle16.copyWith(color: config.textColor),
            ),
          ),

          SizedBox(height: 16.h),

          Text(
            message,
            textAlign: TextAlign.center,
            style: FontStyles.textStyle14.copyWith(color: config.textColor),
          ),
        ],
      ),
    );
  }
}
