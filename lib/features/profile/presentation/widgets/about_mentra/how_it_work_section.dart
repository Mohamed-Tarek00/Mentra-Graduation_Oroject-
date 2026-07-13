import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:mentra/core/constant.dart';
import 'package:mentra/core/utils/font_styles.dart';

class HowItWorksSection extends StatelessWidget {
  const HowItWorksSection({super.key});
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'How It Works',
          style: FontStyles.textStyle16.copyWith(
            fontWeight: FontWeight.w500,
            color: textColor,
          ),
        ),
        SizedBox(height: 16.h),
        const TimelineStep(
          stepNumber: '1',
          title: 'ADHD Assessment',
          description: 'Personalized evaluation of your attention profile',
          icon: 'assets/icons/brain.svg',
          isLast: false,
        ),
        const TimelineStep(
          stepNumber: '2',
          title: 'AI Content Analysis',
          description: 'Smart analysis of your uploaded study material',
          icon: 'assets/icons/robot-outline.svg',
          isLast: false,
        ),
        const TimelineStep(
          stepNumber: '3',
          title: 'Personalized Sessions',
          description: 'Adaptive study plans tailored to your ADHD type',
          icon: 'assets/icons/tabler_book.svg',
          isLast: false,
        ),
        const TimelineStep(
          stepNumber: '4',
          title: 'Focus Tracking',
          description: 'Real-time monitoring and Pomodoro-based sessions',
          icon: 'assets/icons/timer-outline.svg',
          isLast: false,
        ),
        const TimelineStep(
          stepNumber: '5',
          title: 'Learning Insights',
          description: 'Detailed analytics to visualize your progress',
          icon: 'assets/icons/insights-fill.svg',
          isLast: true,
        ),
      ],
    );
  }
}

class TimelineStep extends StatelessWidget {
  final String stepNumber;
  final String title;
  final String description;
  final String icon;
  final bool isLast;
  const TimelineStep({
    super.key,
    required this.stepNumber,
    required this.title,
    required this.description,
    required this.icon,
    required this.isLast,
  });
  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              Container(
                width: 32.r,
                height: 32.r,
                decoration: BoxDecoration(
                  color: kPrimaryColor,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    stepNumber,
                    style: FontStyles.textStyle14.copyWith(
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              if (!isLast)
                Expanded(
                  child: Container(width: 2.w, color: kPrimaryColor),
                ),
            ],
          ),
          SizedBox(width: 16.w),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: isLast ? 0 : 32.h),
              child: Container(
                padding: EdgeInsets.all(16.r),
                decoration: BoxDecoration(
                  border: Border.all(color: Color(0xffC7C7CC)),
                  borderRadius: BorderRadius.circular(16.r),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        SvgPicture.asset(icon),
                        SizedBox(width: 6.w),
                        Expanded(
                          child: Text(
                            title,
                            style: FontStyles.textStyle14.copyWith(
                              fontWeight: FontWeight.w500,
                              color: textColor,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 4.h),
                    Text(description, style: FontStyles.textStyle12),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
