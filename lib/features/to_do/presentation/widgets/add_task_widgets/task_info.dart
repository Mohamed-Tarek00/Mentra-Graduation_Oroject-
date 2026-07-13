import 'package:flutter/material.dart';
import 'package:mentra/core/utils/validator.dart';
import 'package:mentra/features/auth/presentation/widgets/custom_text_field.dart';

class TaskInfoSection extends StatelessWidget {
  const TaskInfoSection({
    required this.titleController,
    required this.descriptionController,
  });

  final TextEditingController titleController;
  final TextEditingController descriptionController;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomTextField(
          label: 'Task Title',
          hint: 'Enter task title',
          controller: titleController,
          validator: Validator.mainValidator,
        ),

        const SizedBox(height: 16),

        CustomTextField(
          label: 'Task Description',
          hint: 'Enter task description',
          controller: descriptionController,
          validator: Validator.mainValidator,
          maxLines: 2,
        ),
      ],
    );
  }
}
