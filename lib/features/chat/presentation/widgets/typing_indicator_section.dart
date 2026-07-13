import 'dart:math' as math; 
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:mentra/core/constant.dart';

class TypingIndicatorBubble extends StatefulWidget {
  const TypingIndicatorBubble({super.key});

  @override
  State<TypingIndicatorBubble> createState() => _TypingIndicatorBubbleState();
}

class _TypingIndicatorBubbleState extends State<TypingIndicatorBubble>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: EdgeInsets.all(4.r),
          decoration: BoxDecoration(
            color: kPrimaryColor,
            shape: BoxShape.circle,
          ),
          child: SvgPicture.asset('assets/icons/mdi_brain.svg'),
        ),
        SizedBox(width: 8.w),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
          decoration: BoxDecoration(
            color: const Color(0xFFEDEDED),
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(4.r),
              topRight: Radius.circular(16.r),
              bottomLeft: Radius.circular(16.r),
              bottomRight: Radius.circular(16.r),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildAnimatedDot(0),
              SizedBox(width: 4.w),
              _buildAnimatedDot(1),
              SizedBox(width: 4.w),
              _buildAnimatedDot(2),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildAnimatedDot(int index) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final double t = _controller.value;
        final double start = index * 0.2;
        final double end = start + 0.4;

        double yOffset = 0.0;
        double opacity = 0.4; 

        if (t >= start && t <= end) {
          final double localT = (t - start) / 0.4;
          final double curve = math.sin(localT * math.pi);
          yOffset = -4.0 * curve;
          opacity = 0.4 + (0.6 * curve);
        }

        return Transform.translate(
          offset: Offset(0, yOffset),
          child: Opacity(opacity: opacity, child: child),
        );
      },
      child: Container(
        width: 6.r,
        height: 6.r,
        decoration: BoxDecoration(
          color: darkGrey, 
          shape: BoxShape.circle,
        ),
      ),
    );
  }
}
