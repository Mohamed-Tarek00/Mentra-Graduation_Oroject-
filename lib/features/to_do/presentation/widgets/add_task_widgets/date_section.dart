import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mentra/core/utils/validator.dart';
import 'package:mentra/features/auth/presentation/widgets/custom_text_field.dart';
import 'package:mentra/features/to_do/presentation/cubits/task_calendar_cubit/task_calendar_cubit.dart';
import 'package:mentra/features/to_do/presentation/cubits/task_calendar_cubit/task_calendar_state.dart';

class DateSection extends StatelessWidget {
  const DateSection({super.key, required this.controller});

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return BlocListener<TaskCalendarCubit, TaskCalendarState>(
      listenWhen: (p, c) => p.dueDate != c.dueDate,
      listener: (context, state) {
        if (state.dueDate != null) {
          controller.text =
              "${state.dueDate!.month}/${state.dueDate!.day}/${state.dueDate!.year}";
        }
      },
      child: CustomTextField(
        label: 'Date',
        hint: 'Select date',
        controller: controller,
        readOnly: true,
        validator: Validator.mainValidator,
        onTap: () => context.read<TaskCalendarCubit>().expand(),
        prefixIcon: const Icon(Icons.calendar_month_rounded),
      ),
    );
  }
}
