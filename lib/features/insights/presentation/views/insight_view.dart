import 'package:flutter/material.dart';
import 'package:mentra/core/constant.dart';
import 'package:mentra/features/insights/presentation/widgets/insight_view_body.dart';

class InsightView extends StatelessWidget {
  const InsightView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kScaffoldColor,
      body: SafeArea(child: InsightViewBody()),
    );
  }
}