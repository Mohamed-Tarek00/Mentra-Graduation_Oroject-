import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mentra/core/constant.dart';
import 'package:mentra/core/utils/font_styles.dart';
import 'package:mentra/core/utils/validator.dart';
import 'package:mentra/core/widgets/snack_bar_helper.dart';
import 'package:mentra/features/auth/domain/entities/register_request_entity.dart';
import 'package:mentra/features/auth/presentation/cubits/register_cubit/register_cubit.dart';
import 'package:mentra/features/auth/presentation/widgets/auth_appbar.dart';
import 'package:mentra/features/auth/presentation/widgets/auth_divider.dart';
import 'package:mentra/features/auth/presentation/widgets/custom_text_field.dart';
import 'package:mentra/features/auth/presentation/widgets/register_button_section.dart';
import 'package:mentra/features/auth/presentation/widgets/social_auth_buttons.dart';
import 'package:mentra/features/auth/presentation/widgets/term_check_box.dart';

class RegisterViewBody extends StatefulWidget {
  const RegisterViewBody({super.key});

  @override
  State<RegisterViewBody> createState() => _RegisterViewBodyState();
}

class _RegisterViewBodyState extends State<RegisterViewBody> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  final FocusNode nameFocus = FocusNode();
  final FocusNode emailFocus = FocusNode();
  final FocusNode passwordFocus = FocusNode();

  bool _conditionAgreed = false;

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();

    nameFocus.dispose();
    emailFocus.dispose();
    passwordFocus.dispose();

    super.dispose();
  }

  void _submitRegister() {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    if (!_conditionAgreed) {
      SnackBarHelper.showFailure(
        context,
        message: 'Please agree to the terms and conditions',
      );
      return;
    }
    final name = nameController.text.trim();
    context.read<RegisterCubit>().register(
      RegisterRequestEntity(
        userName: name,
        displayName: name,
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
        age: 0,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: primaryScreensPadding,
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              const AuthAppbar(title: 'Sign Up'),
              SizedBox(height: 24.h),
              CustomTextField(
                label: 'Name',
                hint: 'Your Name',
                prefixIcon: const Icon(Icons.person_outline),
                keyboardType: TextInputType.name,
                controller: nameController,
                focusNode: nameFocus,
                textInputAction: TextInputAction.next,
                validator: Validator.nameValidator,
                onFieldSubmitted: (_) {
                  FocusScope.of(context).requestFocus(emailFocus);
                },
              ),
              SizedBox(height: 16.h),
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
                  FocusScope.of(context).requestFocus(passwordFocus);
                },
              ),
              SizedBox(height: 16.h),
              CustomTextField(
                label: 'Password',
                hint: 'Secure Password (8+ characters)',
                prefixIcon: const Icon(Icons.lock_outline_rounded),
                isPassword: true,
                keyboardType: TextInputType.visiblePassword,
                controller: passwordController,
                focusNode: passwordFocus,
                textInputAction: TextInputAction.done,
                validator: Validator.passwordValidator,
                onFieldSubmitted: (_) {
                  _submitRegister();
                },
              ),
              TermsCheckbox(
                initialValue: _conditionAgreed,
                onChanged: (value) {
                  setState(() {
                    _conditionAgreed = value;
                  });
                },
                onTermsTap: () {},
              ),
              SizedBox(height: 16.h),
              RegisterButtonSection(onSubmit: _submitRegister),
              SizedBox(height: 24.h),
              const AuthDivider(),
              SizedBox(height: 16.h),
              const SocialAuthButtons(),
              SizedBox(height: 24.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Already a member yet? ',
                    style: FontStyles.textStyle12.copyWith(
                      color: const Color(0xff404043),
                    ),
                  ),
                  Text(
                    'Log In',
                    style: FontStyles.textStyle12.copyWith(
                      color: kPrimaryColor,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
