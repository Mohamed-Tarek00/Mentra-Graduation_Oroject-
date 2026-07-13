import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:mentra/core/utils/font_styles.dart';

class AddTaskHeader extends StatelessWidget {
  const AddTaskHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text("Add New Task", style: FontStyles.textStyle20),
        IconButton(
          onPressed: () => context.pop(),
          icon: const Icon(Icons.close),
        ),
      ],
    );
  }
}
