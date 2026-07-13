import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class IconButtonWidget extends StatelessWidget {
  const IconButtonWidget({
    super.key,
    required this.iconPath,
    required this.backgroundColor,
    this.onTap,
  });
  final String iconPath;
  final Color backgroundColor;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(4.r),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(6.r),
          color: backgroundColor,
        ),
        child: SvgPicture.asset(iconPath, width: 24.r, height: 24.r),
      ),
    );
  }
}
