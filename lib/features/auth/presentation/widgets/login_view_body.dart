import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:mentra/core/constant.dart';
import 'package:mentra/app/router/app_router_names.dart';
import 'package:mentra/core/utils/font_styles.dart';
import 'package:mentra/core/utils/validator.dart';
import 'package:mentra/core/widgets/snack_bar_helper.dart';
import 'package:mentra/features/auth/domain/entities/login_request_entity.dart';
import 'package:mentra/features/auth/presentation/cubits/login_cubit/login_cubit.dart';
import 'package:mentra/features/auth/presentation/widgets/Remember_me.dart';
import 'package:mentra/features/auth/presentation/widgets/auth_appbar.dart';
import 'package:mentra/features/auth/presentation/widgets/auth_divider.dart';
import 'package:mentra/features/auth/presentation/widgets/custom_text_field.dart';
import 'package:mentra/features/auth/presentation/widgets/login_button_section.dart';
import 'package:mentra/features/auth/presentation/widgets/social_auth_buttons.dart';

class LoginViewBody extends StatefulWidget {
  const LoginViewBody({super.key});

  @override
  State<LoginViewBody> createState() => _LoginViewBodyState();
}

class _LoginViewBodyState extends State<LoginViewBody> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  final FocusNode _emailFocus = FocusNode();
  final FocusNode _passwordFocus = FocusNode();

  bool _rememberMe = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();

    _emailFocus.dispose();
    _passwordFocus.dispose();

    super.dispose();
  }

  void _submitLogin(BuildContext context) {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    if (_rememberMe == false) {
      SnackBarHelper.showFailure(
        context,
        message: 'Please enable Remember Me to continue',
      );

      return;
    }

    context.read<LoginCubit>().login(
      LoginRequestEntity(
        email: _emailController.text.trim(),
        password: _passwordController.text.trim(),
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
              const AuthAppbar(title: 'Login'),
              SizedBox(height: 24.h),
              CustomTextField(
                label: 'Email',
                hint: 'your.email@example.com',
                prefixIcon: const Icon(Icons.email_outlined),
                keyboardType: TextInputType.emailAddress,
                controller: _emailController,
                focusNode: _emailFocus,
                textInputAction: TextInputAction.next,
                validator: Validator.emailValidator,
                onFieldSubmitted: (_) {
                  FocusScope.of(context).requestFocus(_passwordFocus);
                },
              ),
              SizedBox(height: 16.h),
              CustomTextField(
                label: 'Password',
                hint: 'Secure Password (8+ characters)',
                prefixIcon: const Icon(Icons.lock_outline_rounded),
                isPassword: true,
                keyboardType: TextInputType.visiblePassword,
                controller: _passwordController,
                focusNode: _passwordFocus,
                textInputAction: TextInputAction.done,
                validator: Validator.passwordValidator,
                onFieldSubmitted: (_) {
                  _submitLogin(context);
                },
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  RememberMe(
                    initialValue: _rememberMe,
                    onChanged: (value) {
                      setState(() {
                        _rememberMe = value;
                      });
                    },
                    onTermsTap: () {},
                  ),
                  TextButton(
                    onPressed: () =>
                        context.push(AppRouterNames.forgetPasswordView),
                    child: Text(
                      'Forget password?',
                      style: FontStyles.textStyle12.copyWith(
                        color: const Color(0xff5690D1),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16.h),
              LoginButtonSection(onSubmit: () => _submitLogin(context)),
              SizedBox(height: 24.h),
              const AuthDivider(),
              SizedBox(height: 16.h),
              const SocialAuthButtons(),
              SizedBox(height: 24.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Don’t have an account? ',
                    style: FontStyles.textStyle12.copyWith(
                      color: const Color(0xff404043),
                    ),
                  ),
                  Text(
                    'Sign Up',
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
