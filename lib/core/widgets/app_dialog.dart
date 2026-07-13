import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:mentra/core/constant.dart';
import 'package:mentra/core/utils/font_styles.dart';


enum DialogStatus { success, error, warning }

class AppDialog extends StatelessWidget {
  final String message;
  final DialogStatus status;
  final VoidCallback? onButtonPressed;
  final String? buttonText;

  const AppDialog({
    super.key,
    required this.message,
    required this.status,
    this.onButtonPressed,
    this.buttonText,
  });

  Color _getColor() {
    switch (status) {
      case DialogStatus.success:
        return const Color(0xff07B469);
      case DialogStatus.error:
        return Colors.red;
      case DialogStatus.warning:
        return Colors.orange;
    }
  }

  Widget _getIcon() {
    switch (status) {
      case DialogStatus.success:
        return SvgPicture.asset('assets/icons/true.svg');
      case DialogStatus.error:
        return const Icon(Icons.close, color: Colors.white);
      case DialogStatus.warning:
        return const Icon(Icons.warning, color: Colors.white);
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = _getColor();

    return Container(
      height: 155.h,
      width: 327.w,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 25,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            height: 65.r,
            width: 65.r,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: color.withOpacity(0.2),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xff07B469).withOpacity(.4),
                  offset: const Offset(0, 5), // أكبر شوية عشان يبقى تحت
                  blurRadius: 80, // ده أهم حاجة (soft shadow)
                  spreadRadius: 15, // بيوسّع الهالة
                  blurStyle: BlurStyle.normal, // مش outer
                ),
              ],
            ),
            child: Container(
              margin: EdgeInsets.all(8.r),
              padding: EdgeInsets.all(12.r),
              decoration: BoxDecoration(color: color, shape: BoxShape.circle),
              child: _getIcon(),
            ),
          ),
          SizedBox(height: 16.h),
          Text(
            message,
            textAlign: TextAlign.center,
            style: FontStyles.textStyle16.copyWith(color: textColor),
          ),

          /// Button (optional)
          if (buttonText != null) ...[
            SizedBox(height: 35.h),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: onButtonPressed ?? () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: color,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16.r),
                  ),
                  padding: EdgeInsets.symmetric(vertical: 14.h),
                ),
                child: Text(buttonText!),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
