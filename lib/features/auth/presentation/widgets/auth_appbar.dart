import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:mentra/core/utils/font_styles.dart';

class AuthAppbar extends StatelessWidget {
  const AuthAppbar({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        GestureDetector(
          onTap: () => context.pop(),
          child: SvgPicture.asset('assets/icons/arrow-left.svg'),
        ),
        SizedBox(width: 16.w),
        Text(title, style: FontStyles.textStyle24),
      ],
    );
  }
}
