import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class IconBox extends StatelessWidget {
  const IconBox({
    super.key,
    required this.iconPath,
    required this.backgroundColor,
  });

  final String iconPath;
  final Color backgroundColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(4.r),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.r),
        color: backgroundColor,
      ),
      child: SvgPicture.asset(iconPath),
    );
  }
}
