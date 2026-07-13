import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mentra/core/constant.dart';
import 'package:mentra/core/utils/font_styles.dart';

class OtpResendTimer extends StatefulWidget {
  final int seconds;
  final VoidCallback? onResend;

  const OtpResendTimer({super.key, required this.seconds, this.onResend});

  @override
  State<OtpResendTimer> createState() => _OtpResendTimerState();
}

class _OtpResendTimerState extends State<OtpResendTimer> {
  late int remainingSeconds;
  Timer? timer;

  bool isFinished = false;
  bool isCoolingDown = false;

  @override
  void initState() {
    super.initState();
    remainingSeconds = widget.seconds;
    startTimer();
  }

  void startTimer() {
    timer?.cancel();
    timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (remainingSeconds == 0) {
        timer?.cancel();
        setState(() {
          isFinished = true;
        });
      } else {
        setState(() {
          remainingSeconds--;
        });
      }
    });
  }

  void restart() {
    setState(() {
      remainingSeconds = widget.seconds;
      isFinished = false;
      isCoolingDown = false;
    });
    startTimer();
  }

  String formatTime(int seconds) {
    final m = seconds ~/ 60;
    final s = seconds % 60;
    return "${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}";
  }

  void handleResend() async {
    if (!isFinished || isCoolingDown) return;

    setState(() {
      isCoolingDown = true;
    });

    widget.onResend?.call();

    await Future.delayed(const Duration(seconds: 2));

    restart();
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          "Code expires in: ${formatTime(remainingSeconds)}",
          style: FontStyles.textStyle12.copyWith(color: textColor),
        ),
        SizedBox(height: 8.h),
        GestureDetector(
          onTap: isFinished && !isCoolingDown ? handleResend : null,
          child: Text(
            isCoolingDown ? "Sending..." : "Resend code",
            style: FontStyles.textStyle12.copyWith(
              color: isFinished
                  ? (isCoolingDown ? Color(0xff8E8E93) : Colors.blue)
                  : Color(0xff8E8E93),
            ),
          ),
        ),
      ],
    );
  }
}
