import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:mentra/core/constant.dart';
import 'package:mentra/core/utils/font_styles.dart';
import 'package:mentra/features/quiz/domain/entity/adhd_level.dart';
import 'package:mentra/features/quiz/presentation/utils/recommendition_ui_mapper.dart';

class RecommendationSection extends StatelessWidget {
  const RecommendationSection({super.key, required this.level});

  final AdhdLevel level;

  @override
  Widget build(BuildContext context) {
    final data = getRecommendations(level);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 24.h),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xffC7C7CC)),
        borderRadius: BorderRadius.circular(24.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              SvgPicture.asset('assets/icons/lamb.svg'),
              SizedBox(width: 8.w),
              Text(
                'Recommended for you',
                style: FontStyles.textStyle16.copyWith(
                  fontWeight: FontWeight.w500,
                  color: textColor,
                ),
              ),
            ],
          ),

          SizedBox(height: 16.h),

          ...data.items.map(
            (item) => Padding(
              padding: EdgeInsets.only(bottom: 12.h),
              child: Row(
                children: [
                  SvgPicture.asset('assets/icons/bullet.svg'),
                  SizedBox(width: 8.w),
                  Expanded(child: Text(item, style: FontStyles.textStyle13)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
