import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mentra/core/constant.dart';
import 'package:mentra/core/utils/font_styles.dart';

class DailyMotivationSection extends StatelessWidget {
  const DailyMotivationSection({super.key});
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Daily Motivation',
              style: FontStyles.textStyle16.copyWith(
                fontWeight: FontWeight.w500,
                color: textColor,
              ),
            ),
            IconButton(
              onPressed: () {},
              icon: Icon(Icons.sync, color: kPrimaryColor, size: 22.r),
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
            ),
          ],
        ),
        SizedBox(height: 16.h),
        Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: Color(0xffC7C7CC)),
            borderRadius: BorderRadius.circular(16.r),
          ),
          child: Text(
            '"Small progress is still progress. Keep going."',
            strutStyle: StrutStyle(fontStyle: FontStyle.italic),
            style: FontStyles.textStyle12.copyWith(color: Color(0xff404043)),
          ),
        ),
      ],
    );
  }
}
