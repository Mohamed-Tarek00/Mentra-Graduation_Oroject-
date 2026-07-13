import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mentra/core/constant.dart';
import 'package:mentra/core/utils/font_styles.dart';

class SoundEffectCard extends StatefulWidget {
  const SoundEffectCard({super.key});
  @override
  State<SoundEffectCard> createState() => _SoundEffectCardState();
}

class _SoundEffectCardState extends State<SoundEffectCard> {
  bool _isSoundEnabled = true;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        border: Border.all(color: strokeColor),
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(4.r),
                decoration: BoxDecoration(
                  color: Color(0xffEEF1FB),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.volume_up_outlined,
                  size: 24.r,
                  color: kPrimaryColor,
                ),
              ),
              SizedBox(width: 16.w),
              Expanded(
                child: Text(
                  'Sound Effect',
                  style: FontStyles.textStyle16.copyWith(color: Colors.black),
                ),
              ),
              Switch(
                value: _isSoundEnabled,
                onChanged: (value) {
                  setState(() {
                    _isSoundEnabled = value;
                  });
                },
                activeThumbColor: Colors.white,
                inactiveThumbColor: Colors.white,
                activeTrackColor: kPrimaryColor,
                inactiveTrackColor: const Color.fromARGB(255, 159, 159, 162),
                trackOutlineColor: WidgetStateProperty.all(Colors.transparent),
              ),
            ],
          ),
          SizedBox(height: 8.h),
          Text(
            'Enable app sounds for quiz feedback, break reminders, achievements, and study session completion.',
            style: FontStyles.textStyle12.copyWith(
              color: Color(0xff404043).withOpacity(.8),
            ),
          ),
        ],
      ),
    );
  }
}
