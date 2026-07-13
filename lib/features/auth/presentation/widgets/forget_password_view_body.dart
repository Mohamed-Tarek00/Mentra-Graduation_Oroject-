import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:mentra/core/constant.dart';
import 'package:mentra/app/router/app_router_names.dart';
import 'package:mentra/core/utils/font_styles.dart';
import 'package:mentra/core/utils/validator.dart';
import 'package:mentra/core/widgets/custom_button.dart';
import 'package:mentra/features/auth/domain/entities/verification_flow.dart';
import 'package:mentra/features/auth/presentation/widgets/auth_appbar.dart';
import 'package:mentra/features/auth/presentation/widgets/custom_text_field.dart';

class ForgetPasswordViewBody extends StatefulWidget {
  const ForgetPasswordViewBody({super.key});

  @override
  State<ForgetPasswordViewBody> createState() => _ForgetPasswordViewBodyState();
}

class _ForgetPasswordViewBodyState extends State<ForgetPasswordViewBody> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final FocusNode emailFocus = FocusNode();
  @override
  void dispose() {
    emailController.dispose();
    emailFocus.dispose();
    super.dispose();
  }

  // void _submitForm() {
  //   if (_formKey.currentState!.validate()) {
  //     FocusScope.of(context).unfocus();
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: SingleChildScrollView(
        child: Padding(
          padding: primaryScreensPadding,
          child: Column(
            children: [
              const AuthAppbar(title: 'Forget Password'),
              SizedBox(height: 24.h),
              Text(
                'Enter your email and we’ll send you a\nlink to reset your password.',
                style: FontStyles.textStyle15.copyWith(
                  fontWeight: FontWeight.w100,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 24.h),
              CustomTextField(
                label: 'Email',
                hint: 'your.email@example.com',
                prefixIcon: const Icon(Icons.email_outlined),
                keyboardType: TextInputType.emailAddress,
                controller: emailController,
                focusNode: emailFocus,
                textInputAction: TextInputAction.next,
                validator: Validator.emailValidator,
                onFieldSubmitted: (_) {
                  FocusScope.of(context).requestFocus(emailFocus);
                },
              ),
              SizedBox(height: 24.h),
              CustomButton(
                title: 'Send',
                onTap: () => context.push(
                  AppRouterNames.verificationView,
                  extra: VerificationFlow.forgetPassword,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
