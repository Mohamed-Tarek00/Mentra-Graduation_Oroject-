import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mentra/core/utils/font_styles.dart';

class TodoTasksCount extends StatelessWidget {
  final bool isLoading;
  final int count;

  const TodoTasksCount({
    super.key,
    required this.isLoading,
    required this.count,
  });

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Text(
          isLoading ? "Loading..." : "$count Tasks",
          style: FontStyles.textStyle12,
        ),
      ),
    );
  }
}
