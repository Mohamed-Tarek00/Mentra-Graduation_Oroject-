import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:mentra/app/router/app_router_names.dart';
import 'package:mentra/core/widgets/custom_button.dart';
import 'package:mentra/core/widgets/custom_loading_indicator.dart';
import 'package:mentra/core/widgets/snack_bar_helper.dart';
import 'package:mentra/features/auth/presentation/cubits/login_cubit/login_cubit.dart';
import 'package:mentra/app/app_cubit/app_cubit.dart';

class LoginButtonSection extends StatelessWidget {
  const LoginButtonSection({super.key, required this.onSubmit});

  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<LoginCubit, LoginState>(
      listener: (context, state) async {
        if (state is LoginSuccess) {
          final appCubit = context.read<AppCubit>();
          await appCubit.setToken(state.response.token);
          await appCubit.loadAppData();
          context.go(AppRouterNames.root);
        }

        if (state is LoginFailure) {
          SnackBarHelper.showFailure(context, message: state.message);
        }
      },
      builder: (context, state) {
        if (state is LoginLoading) {
          return const CustomLoadingIndicator();
        }

        return CustomButton(title: "Login", onTap: onSubmit);
      },
    );
  }
}
