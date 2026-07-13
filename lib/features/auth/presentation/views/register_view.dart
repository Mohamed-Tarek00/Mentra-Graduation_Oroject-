import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mentra/core/constant.dart';
import 'package:mentra/app/di.dart';
import 'package:mentra/features/auth/presentation/cubits/register_cubit/register_cubit.dart';
import 'package:mentra/features/auth/presentation/widgets/register_view_body.dart';
import 'package:mentra/features/profile/presentation/cubits/profile_cubit/profile_cubit.dart';

class RegisterView extends StatelessWidget {
  const RegisterView({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => getIt<RegisterCubit>()),
        BlocProvider(create: (context) => getIt<ProfileCubit>()),
      ],
      child: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Scaffold(
          backgroundColor: kScaffoldColor,
          body: SafeArea(child: RegisterViewBody()),
        ),
      ),
    );
  }
}
