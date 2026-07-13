import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mentra/core/constant.dart';
import 'package:mentra/core/utils/font_styles.dart';

class MissionSection extends StatelessWidget {
  const MissionSection({super.key});
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Our Mission',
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
            border: Border.all(color: Color(0xffC7C7CC)),
            borderRadius: BorderRadius.circular(16.r),
          ),
          child: Text(
            '"Helping ADHD students learn smarter through personalized, AI-powered study experiences that adapt to their unique cognitive needs."',
            style: FontStyles.textStyle12.copyWith(color: Color(0xff404043)),
          ),
        ),
      ],
    );
  }
}
