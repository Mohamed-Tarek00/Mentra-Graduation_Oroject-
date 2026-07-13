import 'package:flutter/material.dart';
import 'package:mentra/core/constant.dart';
import 'package:mentra/features/profile/presentation/widgets/focus_sounds/focus_settings_view_body.dart';

class FocusSettingsView extends StatelessWidget {
  const FocusSettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kScaffoldColor,
      body: SafeArea(child: FocusSettingsViewBody()),
    );
  }
}