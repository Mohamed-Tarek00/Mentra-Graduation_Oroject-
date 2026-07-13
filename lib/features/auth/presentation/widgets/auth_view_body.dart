import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:mentra/core/constant.dart';
import 'package:mentra/app/router/app_router_names.dart';
import 'package:mentra/core/utils/font_styles.dart';
import 'package:mentra/core/widgets/custom_button.dart';

class AuthViewBody extends StatelessWidget {
  const AuthViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: primaryScreensPadding,
        child: Column(
          children: [
            Center(child: Text('Welcome', style: FontStyles.textStyle24)),
            Spacer(flex: 2),
            SvgPicture.asset('assets/icons/app_logo.svg'),
            SizedBox(height: 32.h),
            Text(
              'Let’s make studying stress-free together\n Sign up or log in to get started',
              maxLines: 2,
              textAlign: TextAlign.center,
              style: FontStyles.subText.copyWith(color: Color(0xff404043)),
            ),
            SizedBox(height: 24.h),
            CustomButton(
              title: 'Sign Up',
              onTap: () => context.push(AppRouterNames.registerView),
            ),
            SizedBox(height: 16.h),
            CustomButton(
              title: 'Login',
              buttonColor: Colors.transparent,
              onTap: () => context.push(AppRouterNames.loginView),
            ),
            SizedBox(height: 16.h),
            Spacer(flex: 3),
          ],
        ),
      ),
    );
  }
}
