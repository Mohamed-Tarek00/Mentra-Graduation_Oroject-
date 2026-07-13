import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:mentra/app/router/app_router_names.dart';
import 'package:mentra/core/utils/font_styles.dart';
import 'package:mentra/features/profile/presentation/widgets/settings_section.dart';

class SoundsSection extends StatelessWidget {
  const SoundsSection({super.key});
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Sounds',
          style: FontStyles.textStyle16.copyWith(
            fontWeight: FontWeight.w500,
            color: Colors.black,
          ),
        ),
        SizedBox(height: 16.h),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: Color(0xffC7C7CC)),
            borderRadius: BorderRadius.circular(16.r),
          ),
          child: SettingsTile(
            icon: Icons.volume_up_outlined,
            title: 'Focus Sounds',
            onTap: () => context.push(AppRouterNames.focusSettingsView),
          ),
        ),
      ],
    );
  }
}
