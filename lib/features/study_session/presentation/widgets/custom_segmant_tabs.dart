import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mentra/core/constant.dart';
import 'package:mentra/core/utils/font_styles.dart';

class CustomSegmentedTabs extends StatelessWidget {
  final int selectedIndex;
  final Function(int index) onChanged;

  final String firstTitle;
  final String secondTitle;

  final Color? activeColor;
  final Color inactiveColor;
  final Duration animationDuration;

  const CustomSegmentedTabs({
    super.key,
    required this.selectedIndex,
    required this.onChanged,
    this.firstTitle = "Full Notes",
    this.secondTitle = "Chunk by chunk",
    this.activeColor,
    this.inactiveColor = const Color(0xff8E8E93),
    this.animationDuration = const Duration(milliseconds: 350),
  });

  Widget _buildItem({
    required String title,
    required bool isSelected,
    required double underlineWidth,
    required VoidCallback onTap,
    required Color color,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            title,
            style: FontStyles.textStyle10.copyWith(
              color: isSelected ? activeColor : inactiveColor,
            ),
          ),
          SizedBox(height: 2.h),
          AnimatedContainer(
            duration: animationDuration,
            curve: Curves.easeInOut,
            width: underlineWidth,
            height: 2.h,
            decoration: BoxDecoration(
              color: isSelected ? activeColor : Colors.transparent,
              borderRadius: BorderRadius.circular(2.r),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        _buildItem(
          title: firstTitle,
          isSelected: selectedIndex == 0,
          underlineWidth: 60.w,
          color: selectedIndex == 0
              ? activeColor ?? kPrimaryColor
              : inactiveColor,
          onTap: () => onChanged(0),
        ),
        SizedBox(width: 4.w),
        _buildItem(
          title: secondTitle,
          isSelected: selectedIndex == 1,
          underlineWidth: 95.w,
          color: selectedIndex == 1
              ? activeColor ?? kPrimaryColor
              : inactiveColor,
          onTap: () => onChanged(1),
        ),
      ],
    );
  }
}
