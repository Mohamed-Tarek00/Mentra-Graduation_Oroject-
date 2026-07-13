import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mentra/core/constant.dart';
import 'package:mentra/core/utils/font_styles.dart';
import 'package:mentra/core/widgets/custom_button.dart';

class InitUploadCard extends StatelessWidget {
  const InitUploadCard({super.key, this.ontap});

  final void Function()? ontap;



  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 64.r,
          height: 64.r,
          decoration: BoxDecoration(
            color: const Color(0xFFE9EBF2),
            borderRadius: BorderRadius.circular(16.r),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Icon(Icons.file_copy_outlined, size: 32, color: kPrimaryColor),
        ),
        SizedBox(height: 16.h),
        CustomButton(
          onTap: ontap,
          width: 225.w,
          height: 40.h,
          title: '',
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.file_upload_outlined, color: Colors.white, size: 24),
              SizedBox(width: 8.w),
              Text(
                'Upload Content',
                style: FontStyles.textStyle16.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 8.h),
        Text(
          'PDF, JPG, or PNG (Max 10MB)',
          style: FontStyles.textStyle12.copyWith(
            color: Color(0xff404043).withOpacity(.8),
          ),
        ),
      ],
    );
  }
}
