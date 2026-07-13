import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:mentra/core/constant.dart';
import 'package:mentra/core/utils/font_styles.dart';

class AnswerOption extends StatelessWidget {
  final String text;
  final bool isSelected;
  final VoidCallback onTap;

  const AnswerOption({
    super.key,
    required this.text,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(bottom: 16.h),
        padding: EdgeInsets.all(16.r),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(
            color: isSelected ? kPrimaryColor : Color(0xffC7C7CC),
          ),
          color: isSelected ? Color(0xffEBEFFF) : Color(0xffFDFDFD),
        ),
        child: Row(
          children: [
            Container(
              width: 24.r,
              height: 24.r,
              padding: EdgeInsets.all(4.r),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Color(0xff8C8C8C)),
              ),
              child: isSelected
                  ? SvgPicture.asset('assets/icons/blue_circle.svg')
                  : null,
            ),
            SizedBox(width: 8.w),
            Expanded(child: Text(text, style: FontStyles.textStyle16)),
          ],
        ),
      ),
    );
  }
}
