import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:mentra/app/router/app_router_names.dart';
import 'package:mentra/core/widgets/custom_button.dart';
import 'package:mentra/core/widgets/custom_loading_indicator.dart';
import 'package:mentra/core/widgets/snack_bar_helper.dart';
import 'package:mentra/features/auth/presentation/cubits/register_cubit/register_cubit.dart';
import 'package:mentra/app/app_cubit/app_cubit.dart';

class RegisterButtonSection extends StatelessWidget {
  const RegisterButtonSection({super.key, required this._onSubmit});

  final VoidCallback _onSubmit;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<RegisterCubit, RegisterState>(
      listener: (context, state) async {
        if (state is RegisterSuccess) {
          final appCubit = context.read<AppCubit>();
          await appCubit.setToken(
            state.response.token,
          );
          await appCubit.loadAppData();
          context.go(AppRouterNames.introQuiz);
        }

        if (state is RegisterFailure) {
          SnackBarHelper.showFailure(context, message: state.message);
        }
      },
      builder: (context, state) {
        if (state is RegisterLoading) {
          return const CustomLoadingIndicator();
        }

        return CustomButton(title: 'Sign Up', onTap: _onSubmit);
      },
    );
  }
}
