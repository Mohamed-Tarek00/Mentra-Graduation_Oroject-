import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mentra/app/app_cubit/app_cubit.dart';
import 'package:mentra/core/constant.dart';
import 'package:mentra/features/profile/presentation/widgets/daily_motivation_section.dart';
import 'package:mentra/features/profile/presentation/widgets/profile_header_section.dart';
import 'package:mentra/features/profile/presentation/widgets/settings_section.dart';
import 'package:mentra/features/profile/presentation/widgets/sound_section.dart';

class ProfileViewBody extends StatelessWidget {
  const ProfileViewBody({super.key});
  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppCubit>().state;
    final userSettings = appState.settings;
    return Padding(
      padding: primaryScreensPadding,
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 24.h),
            ProfileHeaderSection(adhdLevel: userSettings?.level),
            SizedBox(height: 24.h),
            const DailyMotivationSection(),
            SizedBox(height: 24.h),
            const SoundsSection(),
            SizedBox(height: 24.h),
            const SettingsSection(),
            SizedBox(height: 40.h),
          ],
        ),
      ),
    );
  }
}
