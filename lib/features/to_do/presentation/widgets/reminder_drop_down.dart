import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mentra/core/constant.dart';
import 'package:mentra/core/utils/font_styles.dart';

class ReminderDropdown extends StatelessWidget {
  const ReminderDropdown({
    super.key,
    required this.value,
    required this.onChanged,
  });

  final int value;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 48.h,
      padding: EdgeInsets.symmetric(horizontal: 16.w),

      decoration: BoxDecoration(
        border: Border.all(color: Color(0xffC7C7CC)),
        borderRadius: BorderRadius.circular(8.r),
      ),

      child: Row(
        children: [
          Expanded(
            child: Text(
              value.toString(),
              style: FontStyles.textStyle12.copyWith(color: textColor),
            ),
          ),

          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              InkWell(
                onTap: () => onChanged(value + 1),
                child: Icon(Icons.keyboard_arrow_up, size: 20.sp),
              ),

              InkWell(
                onTap: () {
                  if (value > 0) {
                    onChanged(value - 1);
                  }
                },
                child: Icon(Icons.keyboard_arrow_down, size: 20.sp),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
