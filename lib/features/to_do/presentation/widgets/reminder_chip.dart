import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mentra/core/constant.dart';
import 'package:mentra/core/utils/font_styles.dart';

class ReminderChip extends StatelessWidget {
  const ReminderChip({
    super.key,
    required this.title,
    required this.isSelected,
    required this.onTap,
  });

  final String title;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        width: 70.w,
        height: 24.h,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isSelected ? kPrimaryColor : const Color(0xffE7E7E7),
          borderRadius: BorderRadius.circular(4.r),
        ),
        child: Text(
          title,
          style: FontStyles.textStyle12.copyWith(
            color: isSelected ? Colors.white : textColor,
          ),
        ),
      ),
    );
  }
}
