import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:mentra/core/constant.dart';
import 'package:mentra/core/utils/font_styles.dart';

class AiPersonalizationSection extends StatelessWidget {
  const AiPersonalizationSection({super.key});
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'AI Personalization',
          style: FontStyles.textStyle16.copyWith(
            fontWeight: FontWeight.w500,
            color: textColor,
          ),
        ),
        SizedBox(height: 16.h),
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(16.r),
          decoration: BoxDecoration(
            border: Border.all(color: Color(0xffC7C7CC)),
            borderRadius: BorderRadius.circular(16.r),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Mentra\'s AI engine continuously learns your study patterns, attention span, and quiz performance to deliver a truly personalized ADHD learning experience.',
                style: FontStyles.textStyle12.copyWith(
                  color: Color(0xff404043).withOpacity(.8),
                ),
              ),
              SizedBox(height: 24.h),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 16.r, vertical: 8.h),
                decoration: BoxDecoration(
                  color: Color(0xffF6F6F6),
                  border: Border.all(color: Color(0xffC7C7CC), width: .5),
                  borderRadius: BorderRadius.circular(14.r),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SvgPicture.asset(
                      'assets/icons/healthicons_ui-secure-outline.svg',
                    ),
                    SizedBox(width: 8.w),
                    Expanded(
                      child: Text(
                        'Your data is private and never shared with third parties.',
                        style: FontStyles.textStyle12.copyWith(
                          color: textColor,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
