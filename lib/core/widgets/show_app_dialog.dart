import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mentra/core/widgets/app_dialog.dart';

void showAppDialog({
  required BuildContext context,
  required String message,
  required DialogStatus status,
  String? buttonText,
  VoidCallback? onPressed,
  bool autoDismiss = true,
}) {
  showGeneralDialog(
    context: context,
    barrierDismissible: true,
    barrierLabel: "",
    barrierColor: Colors.black.withOpacity(0.4),
    transitionDuration: const Duration(milliseconds: 300),

    pageBuilder: (ctx, _, _) {
      if (autoDismiss) {
        Future.delayed(const Duration(seconds: 2), () async {
          if (Navigator.canPop(ctx)) {
            Navigator.pop(ctx);
          }
        });
      }

      return Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: AppDialog(
            message: message,
            status: status,
            buttonText: buttonText,
            onButtonPressed: onPressed,
          ),
        ),
      );
    },

    /// 🔥 Animation
    transitionBuilder: (_, animation, _, child) {
      final curved = CurvedAnimation(
        parent: animation,
        curve: Curves.easeOutBack,
      );

      return Transform.scale(
        scale: Tween<double>(begin: 0.8, end: 1).animate(curved).value,
        child: Opacity(opacity: animation.value, child: child),
      );
    },
  );
}
