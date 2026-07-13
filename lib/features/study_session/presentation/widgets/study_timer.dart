import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mentra/core/constant.dart';
import 'package:mentra/core/utils/font_styles.dart';
import 'package:mentra/core/widgets/custom_button.dart';
import 'package:mentra/features/study_session/presentation/widgets/action_button.dart';

class StudyTimer extends StatelessWidget {
  final String time;
  final double progress;
  final bool isRunning;

  final VoidCallback onPause;
  final VoidCallback onRestart;
  final VoidCallback onEnd;

  const StudyTimer({
    super.key,
    required this.time,
    required this.progress,
    required this.isRunning,
    required this.onPause,
    required this.onRestart,
    required this.onEnd,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
            width: 80.r,
            height: 80.r,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Positioned.fill(
                  child: CircularProgressIndicator(
                    value: progress,
                    strokeWidth: 7.w,
                    backgroundColor: const Color(0xffE7E7E7),
                    color: kPrimaryColor,
                  ),
                ),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    time,
                    style: GoogleFonts.rajdhani(
                      fontSize: 20.sp,
                      fontWeight: FontWeight.w700,
                      color: kPrimaryColor,
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 20.w),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  width: double.infinity,
                  height: 35.h,
                  child: CustomButton(
                    title: '',
                    onTap: onPause,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SvgPicture.asset(
                          isRunning
                              ? 'assets/icons/pause.svg'
                              : 'assets/icons/resume.svg',
                          width: 16.w,
                          height: 16.h,
                        ),
                        SizedBox(width: 8.w),
                        Text(
                          isRunning ? 'Pause' : 'Resume',
                          style: FontStyles.textStyle14.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 10.h),
                Row(
                  children: [
                    Expanded(
                      child: ActionButton(
                        icon: 'assets/icons/restart.svg',
                        text: 'Restart',
                        color: kPrimaryColor,
                        onTap: onRestart,
                      ),
                    ),
                    SizedBox(width: 4.w),
                    Expanded(
                      child: ActionButton(
                        icon: 'assets/icons/stop.svg',
                        text: 'End',
                        color: const Color(0xffE83A3A),
                        onTap: onEnd,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
