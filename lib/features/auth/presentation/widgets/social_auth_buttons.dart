import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class SocialAuthButtons extends StatelessWidget {
  const SocialAuthButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SvgPicture.asset('assets/icons/facebook.svg'),
        SizedBox(width: 20.w),
        SvgPicture.asset('assets/icons/google.svg'),
        SizedBox(width: 20.w),
        SvgPicture.asset('assets/icons/linkedin.svg'),
      ],
    );
  }
}
