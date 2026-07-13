import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:mentra/core/constant.dart';
import 'package:mentra/features/profile/presentation/widgets/about_mentra/about_footer.dart';
import 'package:mentra/features/profile/presentation/widgets/about_mentra/about_header_section.dart';
import 'package:mentra/features/profile/presentation/widgets/about_mentra/adhd_learning_methodology_section.dart';
import 'package:mentra/features/profile/presentation/widgets/about_mentra/ai_personalization_section.dart';
import 'package:mentra/features/profile/presentation/widgets/about_mentra/how_it_work_section.dart';
import 'package:mentra/features/profile/presentation/widgets/about_mentra/key_features_section.dart';
import 'package:mentra/features/profile/presentation/widgets/about_mentra/mission_section.dart';

class AboutMentraViewBody extends StatelessWidget {
  const AboutMentraViewBody({super.key});
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Padding(
        padding: primaryScreensPadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Align(
              alignment: AlignmentGeometry.centerLeft,
              child: GestureDetector(
                onTap: () => context.pop(),
                child: SvgPicture.asset('assets/icons/arrow-left.svg'),
              ),
            ),
            SizedBox(height: 16.h),
            const AboutHeaderSection(),
            SizedBox(height: 24.h),
            const MissionSection(),
            SizedBox(height: 24.h),
            const HowItWorksSection(),
            SizedBox(height: 24.h),
            const AiPersonalizationSection(),
            SizedBox(height: 24.h),
            const KeyFeaturesSection(),
            SizedBox(height: 24.h),
            const LearningMethodologySection(),
            SizedBox(height: 24.h),
            const FooterSection(),
            SizedBox(height: 40.h),
          ],
        ),
      ),
    );
  }
}
