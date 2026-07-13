import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mentra/core/constant.dart';
import 'package:mentra/core/utils/font_styles.dart';

class AnswerWidget extends StatelessWidget {
  const AnswerWidget({super.key, this.onTap, required this.isSelected, required this.option});
  final void Function()? onTap;
  final bool isSelected;
  final String option;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(
            color: isSelected ? kPrimaryColor : strokeColor,
            width: isSelected ? 1.5.w : 1.w,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 24.r,
              height: 24.r,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected ? kPrimaryColor : const Color(0xff8E8E93),
                  width: isSelected ? 6.r : 1.5.r,
                ),
              ),
            ),
            SizedBox(width: 8.w),
            Expanded(
              child: Text(
                option,
                style: FontStyles.textStyle16.copyWith(
                  color: textColor,
                  fontWeight: isSelected ? FontWeight.w500 : FontWeight.normal,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
