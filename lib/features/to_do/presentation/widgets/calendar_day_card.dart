import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mentra/core/constant.dart';
import 'package:mentra/core/utils/font_styles.dart';

class CalendarDayCard extends StatelessWidget {
  const CalendarDayCard({
    super.key,
    required this.dayName,
    required this.dayNumber,
    required this.isSelected,
    this.onTap,
  });
  final String dayName;
  final int dayNumber;
  final bool isSelected;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 350),
        width: 90.w,
        height: 105.h,
        margin: EdgeInsets.only(right: 8.w),
        decoration: BoxDecoration(
          color: isSelected ? kPrimaryColor : Color(0xffEDEDED),
          borderRadius: BorderRadius.circular(24.r),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              dayName,
              style: FontStyles.textStyle18.copyWith(
                color: isSelected ? Colors.white : textColor,
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              dayNumber.toString(),
              style: FontStyles.textStyle32.copyWith(
                color: isSelected ? Colors.white : textColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
