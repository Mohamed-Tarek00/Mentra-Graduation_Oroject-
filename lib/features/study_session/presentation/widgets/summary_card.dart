import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mentra/core/constant.dart';
import 'package:mentra/core/utils/font_styles.dart';
import 'package:skeletonizer/skeletonizer.dart';

class SummaryCard extends StatelessWidget {
  final String? text;
  final bool? isLoading;
  final String title;
  final String? mockText; 

  const SummaryCard({
    super.key,
    this.text,
    this.isLoading,
    required this.title,
    this.mockText,
  });

  @override
  Widget build(BuildContext context) {
    final bool loading = isLoading ?? false;

    final String defaultMockText =
        'Cognitive psychology studies mental processes like thinking, memory, and problem-solving. '
            'Focuses on how people process information from the environment. '
            'Bridges neuroscience and behavior to understand the mind. ' *
        3;

    final String finalMockText = mockText ?? defaultMockText;

    final displayText = loading ? finalMockText : (text ?? '');

    return Skeletonizer(
      enabled: loading,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(16.r),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: const Color(0xffC7C7CC)),
          color: Colors.transparent,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: FontStyles.textStyle16.copyWith(
                fontWeight: FontWeight.w600,
                color: textColor,
              ),
            ),
            SizedBox(height: 16.h),
            Text(
              displayText,
              style: FontStyles.textStyle12.copyWith(
                color: const Color(0xff404043),
                height: 1.6,
              ),
              softWrap: true,
            ),
          ],
        ),
      ),
    );
  }
}
