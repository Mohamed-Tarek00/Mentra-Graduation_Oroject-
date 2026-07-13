import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mentra/core/constant.dart';
import 'package:mentra/core/utils/font_styles.dart';

class KeyFeaturesSection extends StatefulWidget {
  const KeyFeaturesSection({super.key});

  @override
  State<KeyFeaturesSection> createState() => _KeyFeaturesSectionState();
}

class _KeyFeaturesSectionState extends State<KeyFeaturesSection> {
  int? _selectedIndex;

  final List<Map<String, dynamic>> _features = [
    {
      'icon': 'assets/icons/mdi_notes-outline.svg',
      'title': 'AI Summaries',
      'description': 'Instant summaries of complex materials',
    },
    {
      'icon': 'assets/icons/highlight-outlined.svg',
      'title': 'Smart Highlights',
      'description': 'Key points automatically identified',
    },
    {
      'icon': 'assets/icons/quiz2.svg',
      'title': 'Adaptive Quizzes',
      'description': 'Quizzes that adjust to your performance',
    },
    {
      'icon': 'assets/icons/mdi_notes-outline.svg',
      'title': 'Personalized Pomodoro',
      'description': 'Focus timers matched to your ADHD profile',
    },
    {
      'icon': 'assets/icons/insights_enabeled.svg',
      'title': 'Progress Analytics',
      'description': 'Track growth with visual dashboards',
    },
    {
      'icon': 'assets/icons/todo_enabeled.svg',
      'title': 'To-do',
      'description': 'Organize tasks and stay focused',
    },
    {
      'icon': 'assets/icons/chat2.svg',
      'title': 'Chat bot',
      'description': 'AI guidance when you need it',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Key Features',
          style: FontStyles.textStyle16.copyWith(
            fontWeight: FontWeight.w500,
            color: textColor,
          ),
        ),
        SizedBox(height: 16.h),
        Wrap(
          spacing: 8.w,
          runSpacing: 16.h,
          children: List.generate(
            _features.length,
            (index) => FeatureCard(
              icon: _features[index]['icon'],
              title: _features[index]['title'],
              description: _features[index]['description'],
              isPrimary: _selectedIndex == index,
              onTap: () {
                setState(() {
                  _selectedIndex = index;
                });
              },
            ),
          ),
        ),
      ],
    );
  }
}

class FeatureCard extends StatelessWidget {
  final String icon;
  final String title;
  final String description;
  final bool isPrimary;
  final VoidCallback onTap;

  const FeatureCard({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
    required this.onTap,
    this.isPrimary = false,
  });

  @override
  Widget build(BuildContext context) {
    double cardWidth = (MediaQuery.of(context).size.width - 56.w) / 2;
    const duration = Duration(milliseconds: 350);

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: duration,
        curve: Curves.easeInOut,
        width: cardWidth,
        padding: EdgeInsets.all(16.r),
        decoration: BoxDecoration(
          color: isPrimary ? kPrimaryColor : Colors.white,
          border: Border.all(
            color: isPrimary ? kPrimaryColor : const Color(0xffC7C7CC),
          ),
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AnimatedContainer(
              duration: duration,
              curve: Curves.easeInOut,
              padding: EdgeInsets.all(8.r),
              decoration: BoxDecoration(
                color: isPrimary
                    ? const Color(0xffFDFDFD)
                    : const Color(0xffE6E8EE),
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: SvgPicture.asset(icon),
            ),
            SizedBox(height: 8.h),
            AnimatedDefaultTextStyle(
              duration: duration,
              curve: Curves.easeInOut,
              style: FontStyles.textStyle14.copyWith(
                fontWeight: FontWeight.w400,
                color: isPrimary ? const Color(0xffFDFDFD) : Colors.black,
              ),
              child: Text(title),
            ),
            SizedBox(height: 4.h),
            AnimatedDefaultTextStyle(
              duration: duration,
              curve: Curves.easeInOut,
              style: FontStyles.textStyle12.copyWith(
                color: isPrimary
                    ? const Color(0xffE7E7E7)
                    : const Color(0xff404043).withOpacity(.8),
              ),
              child: Text(description),
            ),
          ],
        ),
      ),
    );
  }
}
