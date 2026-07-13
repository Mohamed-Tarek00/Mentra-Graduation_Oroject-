import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:mentra/app/app_cubit/app_cubit.dart';
import 'package:mentra/app/router/app_router_names.dart';
import 'package:mentra/core/constant.dart';
import 'package:mentra/core/utils/font_styles.dart';

class SettingsSection extends StatelessWidget {
  const SettingsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Settings',
          style: FontStyles.textStyle16.copyWith(
            fontWeight: FontWeight.w500,
            color: Colors.black,
          ),
        ),
        SizedBox(height: 16.h),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: Colors.grey.shade300),
            borderRadius: BorderRadius.circular(16.r),
          ),
          child: Column(
            children: [
              SizedBox(height: 8.h),

              SettingsTile(
                icon: Icons.info_outline,
                title: 'Session duration',
                onTap: () {},
              ),

              SettingsTile(
                icon: Icons.notifications_none,
                title: 'Notifications',
                onTap: () {},
              ),

              SettingsTile(
                icon: Icons.info_outline,
                title: 'About Mentra',
                onTap: () {
                  context.push(AppRouterNames.aboutMentraView);
                },
              ),

              SettingsTile(
                icon: Icons.shield_outlined,
                title: 'Privacy & Policy',
                onTap: () {},
              ),

              SettingsTile(
                icon: Icons.logout,
                title: 'Log out',
                isDestructive: true,
                onTap: () async {
                  await context.read<AppCubit>().logout();

                  if (context.mounted) {
                    context.go(AppRouterNames.authView);
                  }
                },
              ),

              SizedBox(height: 8.h),
            ],
          ),
        ),
      ],
    );
  }
}

class SettingsTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;
  final bool isDestructive;

  const SettingsTile({
    super.key,
    required this.icon,
    required this.title,
    required this.onTap,
    this.isDestructive = false,
  });

  @override
  Widget build(BuildContext context) {
    final color = isDestructive
        ? const Color(0xFFE53935)
        : const Color(0xff404043);

    final iconColor = isDestructive ? const Color(0xFFE83A3A) : kPrimaryColor;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(16.r),
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.all(16.r),
          child: Row(
            children: [
              Icon(icon, color: iconColor, size: 22.r),
              SizedBox(width: 16.w),
              Expanded(
                child: Text(
                  title,
                  style: FontStyles.textStyle14.copyWith(
                    fontWeight: FontWeight.w400,
                    color: color,
                  ),
                ),
              ),
              isDestructive
                  ? SvgPicture.asset('assets/icons/arrow-right_red.svg')
                  : SvgPicture.asset('assets/icons/arrow-right.svg'),
            ],
          ),
        ),
      ),
    );
  }
}
