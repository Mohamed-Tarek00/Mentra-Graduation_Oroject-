import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mentra/core/constant.dart';
import 'package:mentra/core/utils/font_styles.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.title,
    this.buttonColor,
    this.onTap,
    this.titleColor,
    this.height,
    this.width,
    this.child,
  });

  final Color? titleColor;
  final String title;
  final Color? buttonColor;
  final VoidCallback? onTap;
  final double? height;
  final double? width;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final Color bgColor = (buttonColor ?? kPrimaryColor);

    final bool isPrimary = bgColor == kPrimaryColor;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(40.r),
        child: Ink(
          height: height ?? 55.h,
          width: width ?? double.infinity,
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: BorderRadius.circular(40.r),
            border: Border.all(
              color: (isPrimary ? Colors.transparent : const Color(0xffC7C7CC)),
            ),
          ),
          child: Center(
            child:
                child ??
                Text(
                  title,
                  style: FontStyles.textStyle22.copyWith(
                    color: isPrimary
                        ? Colors.white
                        : titleColor ?? kPrimaryColor,
                  ),
                ),
          ),
        ),
      ),
    );
  }
}
