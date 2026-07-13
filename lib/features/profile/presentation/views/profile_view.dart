import 'package:flutter/material.dart';
import 'package:mentra/core/constant.dart';
import 'package:mentra/features/profile/presentation/widgets/profile_view_body.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: kScaffoldColor,
        body: SafeArea(child: const ProfileViewBody()),
      ),
    );
  }
}
