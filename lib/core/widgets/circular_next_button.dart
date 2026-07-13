import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mentra/core/constant.dart';

class CircularNextButton extends StatelessWidget {
  final double progress;
  final void Function()? onPressed;

  const CircularNextButton({
    super.key,
    required this.progress,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 125.r,
      height: 125.r,
      child: Stack(
        alignment: Alignment.center,
        children: [
          SizedBox(
            width: 90.r,
            height: 90.r,
            child: CircularProgressIndicator(
              value: 1.0,
              strokeWidth: 4,
              valueColor: AlwaysStoppedAnimation(Color(0xffE7E7E7)),
            ),
          ),
          SizedBox(
            width: 90.r,
            height: 90.r,
            child: CircularProgressIndicator(
              value: progress,
              strokeWidth: 4,
              valueColor: AlwaysStoppedAnimation(kPrimaryColor),
              backgroundColor: Colors.transparent,
            ),
          ),
          GestureDetector(
            onTap: onPressed,
            child: Container(
              width: 64.r,
              height: 64.r,
              decoration: BoxDecoration(
                color: kPrimaryColor,
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.arrow_forward, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}
