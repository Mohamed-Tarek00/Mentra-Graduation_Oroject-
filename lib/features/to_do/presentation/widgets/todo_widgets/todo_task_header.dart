import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mentra/core/utils/font_styles.dart';

class TodoTaskHeader extends StatelessWidget {
  const TodoTaskHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.r),
        child: Text(
          "Tasks",
          style: FontStyles.textStyle16.copyWith(fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}