import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:mentra/core/utils/font_styles.dart';

class ActionButton extends StatelessWidget {
  final String icon;
  final String text;
  final Color color;
  final VoidCallback onTap;

  const ActionButton({
    super.key,
    required this.icon,
    required this.text,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(20.r),

      onTap: onTap,

      child: Container(
        height: 35.h,
        width: 110,

        decoration: BoxDecoration(
          border: Border.all(color: color),
          borderRadius: BorderRadius.circular(20.r),
        ),

        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            SvgPicture.asset(icon),
            SizedBox(width: 4.w),
            Text(
              text,
              style: FontStyles.textStyle14.copyWith(
                color: color,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
