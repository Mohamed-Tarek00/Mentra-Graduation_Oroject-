import 'package:flutter/material.dart';
import 'package:mentra/core/constant.dart';
import 'package:intl/intl.dart';
import 'package:mentra/core/utils/font_styles.dart';


class TodoMonthTitle extends StatelessWidget {
  const TodoMonthTitle({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: primaryScreensPadding,
        child: Text(
          DateFormat('MMMM').format(DateTime.now()),
          style: FontStyles.textStyle24,
        ),
      ),
    );
  }
}
