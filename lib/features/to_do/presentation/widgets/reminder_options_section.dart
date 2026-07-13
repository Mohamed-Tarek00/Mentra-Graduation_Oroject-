import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mentra/core/utils/font_styles.dart';
import 'package:mentra/features/to_do/presentation/widgets/reminder_chip.dart';
import 'package:mentra/features/to_do/presentation/widgets/reminder_drop_down.dart';

class ReminderOptionsSection extends StatelessWidget {
  const ReminderOptionsSection({
    super.key,
    required this.selectedTime,
    required this.onSelected,
    required this.value,
    required this.onValueChanged,
  });

  final String selectedTime;
  final ValueChanged<String> onSelected;

  final int value;
  final ValueChanged<int> onValueChanged;

  static const List<String> times = [
    'At start',
    '5m',
    '10m',
    '15m',
    '30m',
    '60m',
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
          Text(
          'Remind me before task starts',
          style: FontStyles.textStyle12.copyWith(color: Color(0xff404043)),
        ),

        SizedBox(height: 16.h),

        Wrap(
          spacing: 8.w,
          runSpacing: 8.h,
          children: times
              .map(
                (time) => ReminderChip(
                  title: time,
                  isSelected: selectedTime == time,
                  onTap: () => onSelected(time),
                ),
              )
              .toList(),
        ),

        SizedBox(height: 16.h),

        ReminderDropdown(value: value, onChanged: onValueChanged),
      ],
    );
  }
}
