import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mentra/app/di.dart';
import 'package:mentra/app/root/cubit/root_cubit.dart';
import 'package:mentra/app/root/widgets/root_body.dart';

class Root extends StatelessWidget {
  const Root({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: getIt<RootCubit>(),
      child: const RootBody(),
    );
  }
}
