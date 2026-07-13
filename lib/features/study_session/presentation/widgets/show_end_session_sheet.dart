import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:mentra/app/router/app_router_names.dart';
import 'package:mentra/core/constant.dart';
import 'package:mentra/core/utils/font_styles.dart';
import 'package:mentra/core/widgets/custom_button.dart';
import 'package:mentra/features/study_session/presentation/cubits/timer_cubit/timer_cubit.dart';

void showEndSessionSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (_) {
      return Container(
        padding: EdgeInsets.fromLTRB(24.w, 28.h, 24.w, 32.h),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(28.r)),
        ),
        child: SafeArea(
          top: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'End this session?',
                style: FontStyles.textStyle20.copyWith(
                  fontWeight: FontWeight.w500,
                  color: Colors.black,
                ),
              ),

              SizedBox(height: 16.h),

              Text(
                "Your progress won't be saved if you end now.",
                textAlign: TextAlign.center,
                style: FontStyles.textStyle12.copyWith(
                  color: Color(0xFF404043),
                ),
              ),

              SizedBox(height: 24.h),

              CustomButton(
                title: 'Cancel',
                height: 45.h,
                onTap: () {
                  Navigator.pop(context);
                },
              ),

              SizedBox(height: 16.h),

              SizedBox(
                width: double.infinity,
                height: 48.h,
                child: OutlinedButton(
                  onPressed: () {
                    context.go(AppRouterNames.root);
                    context.read<TimerCubit>().stop();
                  },
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: errorColor),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(40.r),
                    ),
                  ),
                  child: Text(
                    "End Session",
                    style: FontStyles.textStyle16.copyWith(
                      color: errorColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}
