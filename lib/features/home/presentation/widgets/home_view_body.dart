import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:mentra/app/app_cubit/app_cubit.dart';
import 'package:mentra/core/constant.dart';
import 'package:mentra/app/router/app_router_names.dart';
import 'package:mentra/core/utils/font_styles.dart';
import 'package:mentra/core/widgets/custom_button.dart';
import 'package:mentra/features/home/presentation/cubits/upload_file_cubit/upload_file_cubit.dart';
import 'package:mentra/features/home/presentation/widgets/home_appbar.dart';
import 'package:mentra/features/home/presentation/widgets/recommendation_card.dart';
import 'package:mentra/features/home/presentation/widgets/upload_content_card.dart';

class HomeViewBody extends StatelessWidget {
  const HomeViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppCubit>().state;
    final user = appState.user;
    final userSettings = appState.settings;

    final uploadState = context.watch<UploadFileCubit>().state;

    final isSessionEnabled = uploadState is UploadFileSuccess;

    final int? lectureId = uploadState is UploadFileSuccess
        ? uploadState.response.id
        : null;

    return SingleChildScrollView(
      child: Padding(
        padding: primaryScreensPadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            HomeAppbar(
              name: user?.displayName ?? 'not found',
              adhdLevel: userSettings?.level ?? 'not selected',
              imageUrl: user?.profilePicturePath,
            ),
            SizedBox(height: 24.h),
            Text(
              'Today’s plan',
              style: FontStyles.textStyle16.copyWith(
                color: textColor,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 8.h),
            const UploadContentCard(),
            SizedBox(height: 16.h),
            Text(
              'Recommended for you',
              style: FontStyles.textStyle16.copyWith(
                color: textColor,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 8.h),
            RecommendationCard(
              studyTime: userSettings?.studyTime,
              adhdLevel: userSettings?.level,
            ),
            SizedBox(height: 24.h),
            CustomButton(
              buttonColor: isSessionEnabled
                  ? kPrimaryColor
                  : kPrimaryColor.withOpacity(.5),
              onTap: isSessionEnabled && lectureId != null
                  ? () {
                      context.push(
                        AppRouterNames.studySessionView,
                        extra: lectureId,
                      );
                      context.read<UploadFileCubit>().resetUpload();
                    }
                  : null,
              title: '',
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.play_arrow_outlined,
                    size: 32,
                    color: Colors.white,
                  ),
                  SizedBox(width: 8.w),
                  Text('Start Session', style: FontStyles.textStyle22),
                ],
              ),
            ),
            SizedBox(height: 24.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Start learning now!',
                  style: FontStyles.textStyle12.copyWith(
                    color: const Color(0xff404043).withOpacity(.8),
                  ),
                ),
                SizedBox(width: 6.w),
                SvgPicture.asset('assets/icons/rocket.svg'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
