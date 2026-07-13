import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mentra/features/auth/presentation/widgets/custom_text_field.dart';
import 'package:mentra/features/to_do/presentation/cubits/task_calendar_cubit/task_calendar_cubit.dart';
import 'package:mentra/features/to_do/presentation/cubits/task_calendar_cubit/task_calendar_state.dart';

class TimeSection extends StatelessWidget {
  const TimeSection({super.key, required this._timeController});

  final TextEditingController _timeController;

  @override
  Widget build(BuildContext context) {
    return BlocListener<TaskCalendarCubit, TaskCalendarState>(
      listenWhen: (prev, curr) => prev.selectedTime != curr.selectedTime,
      listener: (context, state) {
        if (state.selectedTime != null) {
          _timeController.text = state.selectedTime!.format(context);
        }
      },
      child: CustomTextField(
        label: 'Time (Optional)',
        hint: '02:30 PM',
        controller: _timeController,
        readOnly: true,
        onTap: () async {
          final pickedTime = await showTimePicker(
            context: context,
            initialTime: TimeOfDay.now(),
          );

          if (pickedTime != null) {
            context.read<TaskCalendarCubit>().selectTime(pickedTime);
          }
        },
      ),
    );
  }
}
