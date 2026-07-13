import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:mentra/core/constant.dart';
import 'package:mentra/core/utils/font_styles.dart';

class SessionChip extends StatelessWidget {
  const SessionChip({
    super.key,
    required this.title,
    required this.iconPath,
    required this.isSelected,
    this.onTap,
  });

  final String title;
  final String iconPath;
  final bool isSelected;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeInOut,
        padding: EdgeInsets.symmetric(vertical: 3.h, horizontal: 14.w),
        decoration: BoxDecoration(
          color: isSelected ? kPrimaryColor : Colors.transparent,
          borderRadius: BorderRadius.circular(999.r),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgPicture.asset(
              iconPath,
              colorFilter: ColorFilter.mode(
                isSelected ? Color(0xffFDFDFD) : const Color(0xff58657C),
                BlendMode.srcIn,
              ),
            ),
            SizedBox(width: 6.w),
            AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 250),
              style: FontStyles.textStyle12.copyWith(
                fontWeight: FontWeight.w600,
                color: isSelected ? Color(0xffFDFDFD) : const Color(0xff58657C),
              ),
              child: Text(title),
            ),
          ],
        ),
      ),
    );
  }
}
