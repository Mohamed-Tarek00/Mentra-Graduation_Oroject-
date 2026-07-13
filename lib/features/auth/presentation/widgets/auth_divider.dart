import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mentra/core/utils/font_styles.dart';

class AuthDivider extends StatelessWidget {
  const AuthDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Expanded(
          child: Container(
            width: double.infinity,
            height: 2.h,
            color: Color(0xffC7C7CC),
          ),
        ),
        SizedBox(width: 5.w),
        Text(
          'OR Continue With',
          style: FontStyles.textStyle12.copyWith(color: Color(0xff404043)),
        ),
        SizedBox(width: 5.w),
        Expanded(
          child: Container(height: 2.h, color: Color(0xffC7C7CC)),
        ),
      ],
    );
  }
}
