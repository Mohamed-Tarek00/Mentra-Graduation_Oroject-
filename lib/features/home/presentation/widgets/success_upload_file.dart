import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:mentra/core/constant.dart';
import 'package:mentra/core/utils/font_styles.dart';
import 'package:mentra/core/widgets/icon_button_widget.dart';
import 'package:mentra/features/home/presentation/cubits/upload_file_cubit/upload_file_cubit.dart';

class SuccessUploadFile extends StatelessWidget {
  final String fileName;

  const SuccessUploadFile({super.key, required this.fileName});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: 52.r,
          height: 52.r,
          decoration: BoxDecoration(
            color: const Color(0xFFE9EBF2),
            borderRadius: BorderRadius.circular(16.r),
          ),
          child: Icon(Icons.file_copy_outlined, size: 32, color: kPrimaryColor),
        ),

        SizedBox(width: 12.w),

        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 125.w,
              child: Text(
                overflow: TextOverflow.ellipsis,
                fileName,
                style: FontStyles.textStyle14.copyWith(
                  color: textColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),

            SizedBox(height: 4.h),

            Row(
              children: [
                SvgPicture.asset('assets/icons/check.svg'),
                SizedBox(width: 4.w),

                Text(
                  'Completed',
                  style: FontStyles.textStyle10.copyWith(
                    color: const Color(0xff404043),
                  ),
                ),
              ],
            ),
          ],
        ),

        Spacer(),

        IconButtonWidget(
          iconPath: 'assets/icons/delete_icon.svg',
          backgroundColor: Color(0xffF8E9E9),
          onTap: ()  {
          //  await Future.delayed(const Duration(milliseconds: 100));

            if (context.mounted) {
              context.read<UploadFileCubit>().resetUpload();
            }
          },
        ),
      ],
    );
  }
}
