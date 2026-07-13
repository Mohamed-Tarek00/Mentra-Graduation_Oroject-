import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:mentra/core/constant.dart';
import 'package:mentra/core/utils/font_styles.dart';
import 'package:mentra/features/profile/presentation/widgets/focus_sounds/focus_environment_section.dart';
import 'package:mentra/features/profile/presentation/widgets/focus_sounds/sound_effect_card.dart';

class FocusSettingsViewBody extends StatelessWidget {
  const FocusSettingsViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: primaryScreensPadding,
      child: SingleChildScrollView(
        child: Column(
          children: [
            Row(
              children: [
                GestureDetector(
                  onTap: () => context.pop(),
                  child: SvgPicture.asset('assets/icons/arrow-left.svg'),
                ),
                SizedBox(width: 16.w),
                Text('Focus settings', style: FontStyles.textStyle24),
              ],
            ),
            SizedBox(height: 24.h),
            const SoundEffectCard(),
            SizedBox(height: 24.h),
            const FocusEnvironmentSection(),
            SizedBox(height: 40.h),
          ],
        ),
      ),
    );
  }
}
