import 'package:flutter/material.dart';
import 'package:mentra/core/constant.dart';
import 'package:mentra/features/home/presentation/widgets/home_view_body.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: kScaffoldColor,
      body: const SafeArea(child: HomeViewBody()),
    );
  }
}
