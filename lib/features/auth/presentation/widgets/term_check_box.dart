import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:mentra/core/utils/font_styles.dart';

class TermsCheckbox extends StatefulWidget {
  final bool initialValue;
  final ValueChanged<bool> onChanged;
  final VoidCallback onTermsTap;

  const TermsCheckbox({
    super.key,
    this.initialValue = false,
    required this.onChanged,
    required this.onTermsTap,
  });

  @override
  _TermsCheckboxState createState() => _TermsCheckboxState();
}

class _TermsCheckboxState extends State<TermsCheckbox> {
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
        Expanded(
          child: RichText(
            text: TextSpan(
              text: 'I agree to the ',
              style: FontStyles.textStyle12.copyWith(color: Color(0xff404043)),
              children: [
                TextSpan(
                  text: 'terms and conditions',
                  style: FontStyles.textStyle12.copyWith(
                    color: Color(0xff5690D1),
                    decoration: TextDecoration.underline,
                  ),
                  recognizer: TapGestureRecognizer()..onTap = widget.onTermsTap,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
