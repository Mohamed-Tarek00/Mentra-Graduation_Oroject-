import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:mentra/core/constant.dart';
import 'package:mentra/core/utils/font_styles.dart';
import 'package:mentra/features/profile/presentation/widgets/focus_sounds/environment_option_card.dart';

class FocusEnvironmentSection extends StatefulWidget {
  const FocusEnvironmentSection({super.key});
  @override
  State<FocusEnvironmentSection> createState() =>
      _FocusEnvironmentSectionState();
}

class _FocusEnvironmentSectionState extends State<FocusEnvironmentSection> {
  int _selectedIndex = 0;
  final List<Map<String, dynamic>> _environments = [
    {'icon': 'assets/icons/rain.svg', 'title': 'Rain'},
    {'icon': 'assets/icons/forest-outline.svg', 'title': 'Forest'},
    {'icon': 'assets/icons/ocean.svg', 'title': 'Ocean'},
    {'icon': 'assets/icons/noise.svg', 'title': 'White noise'},
    {'icon': 'assets/icons/mute.svg', 'title': 'Silent'},
  ];
  @override
  Widget build(BuildContext context) {
    final currentEnv = _environments[_selectedIndex];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            SvgPicture.asset('assets/icons/music.svg'),
            SizedBox(width: 8.w),
            Text(
              'Focus Environment',
              style: FontStyles.textStyle16.copyWith(color: Colors.black),
            ),
          ],
        ),
        SizedBox(height: 16.h),
        Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
          decoration: BoxDecoration(
            color: const Color(0xFFF6F6F6),
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(color: strokeColor),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Currently playing',
                style: FontStyles.textStyle12.copyWith(color: Color(0xff404043).withOpacity(.8)),
              ),
              SizedBox(height: 4.h),
              Row(
                children: [
                 SvgPicture.asset(currentEnv['icon']),
                  SizedBox(width: 8.w),
                  Text(
                    currentEnv['title'],
                    style:FontStyles.textStyle16.copyWith(color: textColor),
                  ),
                ],
              ),
            ],
          ),
        ),
        SizedBox(height: 20.h),
        ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: _environments.length,
          separatorBuilder: (context, index) => SizedBox(height: 12.h),
          itemBuilder: (context, index) {
            final env = _environments[index];
            return EnvironmentOptionCard(
              icon: env['icon'],
              title: env['title'],
              isSelected: _selectedIndex == index,
              onTap: () {
                setState(() {
                  _selectedIndex = index;
                });
              },
            );
          },
        ),
      ],
    );
  }
}
