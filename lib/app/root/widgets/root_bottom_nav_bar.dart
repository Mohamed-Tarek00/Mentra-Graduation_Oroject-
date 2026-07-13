import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mentra/core/constant.dart';
import 'package:mentra/app/root/constant/root_tabs.dart';

class RootBottomNavBar extends StatelessWidget {
  const RootBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      backgroundColor: kScaffoldColor,
      currentIndex: currentIndex,
      onTap: onTap,
      type: BottomNavigationBarType.fixed,
      elevation: 0,

      // 🔥 better UX (optional but production-safe)
      selectedFontSize: 12,
      unselectedFontSize: 12,

      items: rootTabs.map((tab) {
        return BottomNavigationBarItem(
          icon: SvgPicture.asset(tab.iconPath, width: 20.w, height: 20.h),
          activeIcon: SvgPicture.asset(
            tab.activeIconPath,
            width: 22.w,
            height: 22.h,
          ),
          label: tab.label,
        );
      }).toList(),
    );
  }
}
