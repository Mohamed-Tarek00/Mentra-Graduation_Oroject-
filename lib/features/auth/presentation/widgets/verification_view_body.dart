import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:mentra/core/constant.dart';
import 'package:mentra/app/router/app_router_names.dart';
import 'package:mentra/core/utils/font_styles.dart';
import 'package:mentra/core/widgets/app_dialog.dart';
import 'package:mentra/core/widgets/custom_button.dart';
import 'package:mentra/core/widgets/show_app_dialog.dart';
import 'package:mentra/features/auth/domain/entities/verification_flow.dart';
import 'package:mentra/features/auth/presentation/widgets/auth_appbar.dart';
import 'package:mentra/features/auth/presentation/widgets/otp_input_fields.dart';
import 'package:mentra/features/auth/presentation/widgets/otp_timer.dart';

class VerificationViewBody extends StatefulWidget {
  const VerificationViewBody({super.key, required this.flow});
  final VerificationFlow flow;

  @override
  State<VerificationViewBody> createState() => _VerificationViewBodyState();
}

class _VerificationViewBodyState extends State<VerificationViewBody> {
  bool isOtpComplete = false;

  @override
  Widget build(BuildContext context) {
    return Form(
      child: SingleChildScrollView(
        child: Padding(
          padding: primaryScreensPadding,
          child: Column(
            children: [
              AuthAppbar(title: 'Verification'),
              SizedBox(height: 24.h),
              SvgPicture.asset(
                'assets/banners/verification_banner.svg',
                width: 325.w,
                height: 185.h,
              ),
              SizedBox(height: 16.h),
              Text(
                'Please enter the code we sent to\n your.email@example.com',
                style: FontStyles.textStyle16,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 16.h),
              OtpField(
                hasError: false,
                errorText: "Invalid code",
                onChanged: (value) {
                  setState(() {
                    isOtpComplete = value.length == 4;
                  });
                },
                onCompleted: (code) {
                  setState(() {
                    isOtpComplete = true;
                  });
                },
              ),
              SizedBox(height: 64.h),
              OtpResendTimer(
                seconds: 180,
                onResend: () {
                  print("Resend OTP API");
                },
              ),
              SizedBox(height: 24.h),
              CustomButton(
                title: 'Verify',
                buttonColor: isOtpComplete
                    ? kPrimaryColor
                    : kPrimaryColor.withOpacity(.5),
                titleColor: Colors.white,
                onTap: isOtpComplete
                    ? () {
                        if (widget.flow == VerificationFlow.forgetPassword) {
                          context.push(AppRouterNames.resetPassword);
                        } else {
                          showAppDialog(
                            context: context,
                            message: 'OTP verified successfully!',
                            status: DialogStatus.success,
                          );
                          Future.delayed(const Duration(seconds: 2), () async {
                            context.go(AppRouterNames.introQuiz);
                          });
                        }
                      }
                    : null,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
