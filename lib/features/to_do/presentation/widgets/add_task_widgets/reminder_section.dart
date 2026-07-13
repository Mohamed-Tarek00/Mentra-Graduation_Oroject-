import 'package:flutter/material.dart';
import 'package:mentra/features/to_do/presentation/widgets/remind_me_card.dart';
import 'package:mentra/features/to_do/presentation/widgets/reminder_options_section.dart';

class ReminderSection extends StatelessWidget {
  const ReminderSection({super.key, 
    required this.isRemindMe,
    required this.selectedTime,
    required this.reminderValue,
    required this.onToggle,
    required this.onTimeChange,
    required this.onValueChange,
  });

  final bool isRemindMe;
  final String selectedTime;
  final int reminderValue;

  final ValueChanged<bool> onToggle;
  final ValueChanged<String> onTimeChange;
  final ValueChanged<int> onValueChange;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        RemindMeCard(isRemindMe: isRemindMe, onChanged: onToggle),
        const SizedBox(height: 16),
        if (isRemindMe)
          ReminderOptionsSection(
            selectedTime: selectedTime,
            onSelected: onTimeChange,
            value: reminderValue,
            onValueChanged: onValueChange,
          ),
      ],
    );
  }
}
