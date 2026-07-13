import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mentra/core/constant.dart';
import 'package:mentra/core/utils/font_styles.dart';

class FooterSection extends StatelessWidget {
  const FooterSection({super.key});
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 20.w),
      decoration: BoxDecoration(
        color: Color(0xffF6F6F6),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: strokeColor),
      ),
      child: Column(
        children: [
          Text(
            'Mentra v1.0',
            style: FontStyles.textStyle14.copyWith(
              color: Colors.black,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            'Graduation Project 2024 - Built for ADHD learners',
            style: FontStyles.textStyle12.copyWith(
              color: Color(0xff404043).withOpacity(.8),
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
