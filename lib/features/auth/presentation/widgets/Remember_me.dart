import 'package:flutter/material.dart';
import 'package:mentra/core/utils/font_styles.dart';

class RememberMe extends StatefulWidget {
  const RememberMe({
    super.key,
    required this.initialValue,
    required this.onChanged,
    required this.onTermsTap,
  });
  final bool initialValue;
  final ValueChanged<bool> onChanged;
  final VoidCallback onTermsTap;

  @override
  State<RememberMe> createState() => _RememberMeState();
}

class _RememberMeState extends State<RememberMe> {
  late bool isChecked;
  @override
  void initState() {
    super.initState();
    isChecked = widget.initialValue;
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Checkbox(
          value: isChecked,
          onChanged: (value) {
            setState(() {
              isChecked = value!;
            });
            widget.onChanged(isChecked);
          },
        ),
        Text(
          'Remember me',
          style: FontStyles.textStyle12.copyWith(color: Color(0xff404043)),
        ),
      ],
    );
  }
}
