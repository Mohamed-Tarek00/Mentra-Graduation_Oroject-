import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mentra/features/study_session/presentation/widgets/summary_card.dart';

class HighlightSection extends StatelessWidget {
  const HighlightSection({
    super.key,
    required this.highlights,
    required this.isLoading,
  });

  final List<String> highlights;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final String formattedText = highlights.isNotEmpty
        ? highlights
              .asMap()
              .entries
              .map((entry) {
                final index = entry.key + 1;
                return '$index- ${entry.value}';
              })
              .join('\n\n')
        : '';

    final String highlightMockText =
        '1- This is a placeholder for the first highlight point.\n\n'
        '2- Another important key takeaway from the lecture goes here.\n\n'
        '3- A third crucial point that helps you remember the main topic.\n\n'
        '4- Additional context for the study session to show loading.\n\n'
        '5- Final key point to complete the beautiful skeleton view.';

    return Column(
      children: [
        SizedBox(height: 24.h),
        SummaryCard(
          text: formattedText,
          isLoading: isLoading,
          title: 'Key Points To Remember',
          mockText: highlightMockText, // باصينا الـ mockText المخصص
        ),
      ],
    );
  }
}
