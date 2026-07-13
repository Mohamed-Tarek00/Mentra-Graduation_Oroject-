import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mentra/core/constant.dart';
import 'package:mentra/core/utils/font_styles.dart';
import 'package:mentra/core/utils/validator.dart';
import 'package:mentra/core/widgets/app_dialog.dart';
import 'package:mentra/core/widgets/custom_button.dart';
import 'package:mentra/core/widgets/show_app_dialog.dart';
import 'package:mentra/features/auth/presentation/widgets/auth_appbar.dart';
import 'package:mentra/features/auth/presentation/widgets/custom_text_field.dart';

class ResetPasswordViewBody extends StatefulWidget {
  const ResetPasswordViewBody({super.key});

  @override
  State<ResetPasswordViewBody> createState() => _ResetPasswordViewBodyState();
}

class _ResetPasswordViewBodyState extends State<ResetPasswordViewBody> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController newPassword = TextEditingController();
  final TextEditingController confirmPassword = TextEditingController();

  final FocusNode newPasswordFocus = FocusNode();
  final FocusNode confirmPasswordFocus = FocusNode();
  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: SingleChildScrollView(
        child: Padding(
          padding: primaryScreensPadding,
          child: Column(
            children: [
              AuthAppbar(title: 'Reset Password'),
              SizedBox(height: 24.h),
              Text(
                'Enter your new password to get back on track.',
                textAlign: TextAlign.center,
                style: FontStyles.textStyle16,
                maxLines: 2,
              ),
              SizedBox(height: 24.h),
              CustomTextField(
                label: 'New Password',
                hint: 'Secure Password (8+ characters)',
                controller: newPassword,
                validator: Validator.passwordValidator,
                isPassword: true,
                prefixIcon: const Icon(Icons.lock_outline_rounded),
                keyboardType: TextInputType.visiblePassword,
                focusNode: newPasswordFocus,
                onFieldSubmitted: (_) =>
                    FocusScope.of(context).requestFocus(confirmPasswordFocus),
              ),
              SizedBox(height: 16.h),
              CustomTextField(
                label: 'Confirm Password',
                hint: '• • • • • • • •',
                controller: confirmPassword,
                validator: Validator.passwordValidator,
                isPassword: true,
                prefixIcon: const Icon(Icons.lock_outline_rounded),
                keyboardType: TextInputType.visiblePassword,
                focusNode: confirmPasswordFocus,
                onFieldSubmitted: (_) {},
              ),
              SizedBox(height: 24.h),
              CustomButton(
                title: 'Save',
                onTap: () => showAppDialog(
                  context: context,
                  message: 'Password updated successfully!',
                  status: DialogStatus.success,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
