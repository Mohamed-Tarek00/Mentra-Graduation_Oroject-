import 'package:flutter/material.dart';
import 'package:mentra/core/constant.dart';
import 'package:mentra/features/profile/presentation/widgets/about_mentra/about_mentra_view_body.dart';

class AboutMentraView extends StatelessWidget {
  const AboutMentraView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kScaffoldColor,
      body: SafeArea(child: AboutMentraViewBody()),
    );
  }
}