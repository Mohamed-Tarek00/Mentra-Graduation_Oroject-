import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:mentra/core/constant.dart';
import 'package:mentra/app/router/app_router_names.dart';
import 'package:mentra/core/utils/adhd_level_mapper.dart';
import 'package:mentra/core/utils/font_styles.dart';
import 'package:mentra/core/widgets/custom_button.dart';
import 'package:mentra/features/quiz/domain/entity/user_settings.dart';
import 'package:mentra/features/quiz/presentation/widgets/adhd_level_section.dart';
import 'package:mentra/features/quiz/presentation/widgets/recommendation_section.dart';

class QuizResultViewBody extends StatelessWidget {
  const QuizResultViewBody({super.key, required this.result});

  final QuizResultEntity result;

  @override
  Widget build(BuildContext context) {
    final levelEnum = mapLevel(result.level);

    return SingleChildScrollView(
      child: Padding(
        padding: primaryScreensPadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Center(child: Text('Your Results', style: FontStyles.textStyle24)),

            SizedBox(height: 24.h),

            Text(
              'This is a helpful indicator of your focus patterns.',
              maxLines: 2,
              style: FontStyles.textStyle16.copyWith(
                color: const Color(0xff404043).withOpacity(.8),
              ),
              textAlign: TextAlign.center,
            ),

            SizedBox(height: 24.h),

            AdhdLevelSection(
              level: levelEnum,
              message: result.recommendationMessage,
            ),

            SizedBox(height: 16.h),

            RecommendationSection(level: levelEnum),

            SizedBox(height: 24.h),

            CustomButton(
              title: 'Continue',
              onTap: () => context.go(AppRouterNames.root),
            ),

            SizedBox(height: 24.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SvgPicture.asset('assets/icons/reload.svg'),
                SizedBox(width: 4.w),
                Text(
                  'Retake quiz',
                  style: FontStyles.textStyle16.copyWith(
                    fontWeight: FontWeight.w500,
                    color: kPrimaryColor,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
