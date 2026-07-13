import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mentra/core/utils/font_styles.dart';
import 'package:mentra/features/insights/presentation/widgets/icon_box.dart';

class InsightCard extends StatelessWidget {
  final String iconPath;
  final String value;
  final String label;
  final Color? iconBackgroundColor;
  final Color? borderColor;

  const InsightCard({
    super.key,
    required this.iconPath,
    required this.value,
    required this.label,
    this.iconBackgroundColor,
    this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 135.h,
      width: 150.w,
      padding: EdgeInsets.only(left: 16.w),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16.r),
        color: Colors.transparent,
        border: Border.all(color: borderColor ?? const Color(0xffC7C7CC)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          IconBox(
            iconPath: iconPath,
            backgroundColor: iconBackgroundColor ?? const Color(0xffEAF1FF),
          ),
          SizedBox(height: 8.h),
          Text(value, style: FontStyles.textStyle20),
          SizedBox(height: 4.h),
          Text(label, style: FontStyles.textStyle14),
        ],
      ),
    );
  }
}
