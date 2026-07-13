import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mentra/features/study_session/presentation/widgets/summary_card.dart';

class SummarySection extends StatefulWidget {
  final int documentId;
  final String text;
  final bool isLoading;

  const SummarySection({
    super.key,
    required this.documentId,
    required this.text,
    required this.isLoading,
  });

  @override
  State<SummarySection> createState() => _SummarySectionState();
}

class _SummarySectionState extends State<SummarySection> {
  int selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 24.h),
        SummaryCard(
          isLoading: widget.isLoading,
          title: 'Summary',
          text: widget.text,
        ),
        SizedBox(height: 24.h),
      ],
    );
  }
}
