import 'package:flutter/material.dart';
import 'package:mentra/core/constant.dart';
import 'package:mentra/features/auth/domain/entities/verification_flow.dart';
import 'package:mentra/features/auth/presentation/widgets/verification_view_body.dart';

class VerificationView extends StatelessWidget {
  const VerificationView({super.key, required this.flow});
  final VerificationFlow flow;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: kScaffoldColor,
        body: SafeArea(child: VerificationViewBody(flow: flow)),
      ),
    );
  }
}
