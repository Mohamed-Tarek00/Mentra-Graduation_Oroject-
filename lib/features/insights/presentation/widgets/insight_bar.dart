import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mentra/core/constant.dart';
import 'package:mentra/core/utils/font_styles.dart';

class InsightBar extends StatelessWidget {
  final int value;
  final bool isSelected;
  final String label;

  const InsightBar({
    super.key,
    required this.value,
    required this.isSelected,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Text(
          '${value}m',
          style: FontStyles.textStyle11.copyWith(
            color: isSelected
                ? kPrimaryColor
                : Color.fromARGB(255, 208, 207, 207),
          ),
        ),

        SizedBox(height: 4.h),

        AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          width: 32.w,
          height: (value * 1.2).h,
          decoration: BoxDecoration(
            color: isSelected
                ? kPrimaryColor
                : const Color.fromARGB(255, 208, 207, 207),
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(8.r),
              topRight: Radius.circular(8.r),
            ),
          ),
        ),

        SizedBox(height: 4.h),

        Text(
          label,
          style: FontStyles.textStyle11.copyWith(
            color: isSelected
                ? kPrimaryColor
                : Color.fromARGB(255, 208, 207, 207),
          ),
        ),
      ],
    );
  }
}
