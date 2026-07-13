import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mentra/core/constant.dart';
import 'package:mentra/core/utils/font_styles.dart';
import 'package:mentra/core/widgets/icon_button_widget.dart';

class RemindMeCard extends StatelessWidget {
  const RemindMeCard({
    super.key,
    required this.isRemindMe,
    required this.onChanged,
  });

  final bool isRemindMe;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),

      decoration: BoxDecoration(
        color: const Color(0xffF6F6F6),
        borderRadius: BorderRadius.circular(8.r),
      ),

      child: Row(
        children: [
          IconButtonWidget(
            iconPath: isRemindMe
                ? 'assets/icons/notification.svg'
                : 'assets/icons/notification-off.svg',

            backgroundColor: isRemindMe
                ? const Color(0xffFFF8EB)
                : Colors.transparent,
          ),

          SizedBox(width: 8.w),

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Remind me',
                style: FontStyles.textStyle12.copyWith(color: textColor),
              ),

              SizedBox(height: 4.h),

              Text(
                'Get notification for this task',
                style: FontStyles.textStyle10.copyWith(
                  color: const Color(0xff404043),
                ),
              ),
            ],
          ),

          const Spacer(),

          Switch(
            value: isRemindMe,

            onChanged: onChanged,

            activeThumbColor: Colors.white,
            inactiveThumbColor: Colors.white,

            activeTrackColor: kPrimaryColor,
            inactiveTrackColor: const Color(0xff8E8E93),

            trackOutlineColor: WidgetStateProperty.all(Colors.transparent),
          ),
        ],
      ),
    );
  }
}
