import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:mentra/core/utils/font_styles.dart';

class FocusInsightCard extends StatelessWidget {
  const FocusInsightCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20.r),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16.r),
        color: Color(0xffF6F6F6),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.15),
            blurRadius: 20,
            spreadRadius: -5,
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(16.r),
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
            child: SvgPicture.asset('assets/icons/peak_focus.svg'),
          ),
          SizedBox(width: 16.w),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'peak focus time 5PM -8 PM',
                style: FontStyles.textStyle14.copyWith(color: Colors.black),
              ),
              SizedBox(height: 4.h),
              Text(
                'Highest average focus session',
                style: FontStyles.textStyle10.copyWith(
                  color: Color(0xff404043).withOpacity(.8),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
