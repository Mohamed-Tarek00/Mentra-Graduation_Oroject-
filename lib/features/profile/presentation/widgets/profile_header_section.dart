import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mentra/app/app_cubit/app_cubit.dart';
import 'package:mentra/core/constant.dart';
import 'package:mentra/core/utils/app_network_image.dart';
import 'package:mentra/core/utils/font_styles.dart';
import 'package:mentra/core/utils/style_helper.dart';
import 'package:mentra/core/widgets/image_picker_helper.dart';
import 'package:mentra/features/profile/presentation/cubits/profile_cubit/profile_cubit.dart';

class ProfileHeaderSection extends StatelessWidget {
  const ProfileHeaderSection({super.key, required this.adhdLevel});
  final String? adhdLevel;

  @override
  Widget build(BuildContext context) {
    final style = AdhdLevelStyles.fromLevel(adhdLevel);
    return Column(
      children: [
        Center(
          child: Stack(
            children: [
              BlocBuilder<ProfileCubit, ProfileState>(
                builder: (context, state) {
                  bool isUploading = false;
                  String? rawPath;
                  if (state is ProfileLoaded) {
                    rawPath = state.response.profilePicturePath;
                  } else if (state is ProfileUploading) {
                    isUploading = true;
                    rawPath = context
                        .read<AppCubit>()
                        .state
                        .user
                        ?.profilePicturePath;
                  } else {
                    rawPath = context
                        .read<AppCubit>()
                        .state
                        .user
                        ?.profilePicturePath;
                  }
                  String? imageUrl;
                  if (rawPath != null && rawPath.isNotEmpty) {
                    imageUrl = rawPath.startsWith('http')
                        ? rawPath
                        : '$kImageBaseUrl$rawPath';
                  }
                  return Stack(
                    alignment: Alignment.center,
                    children: [
                      AppNetworkImage(
                        imageUrl: imageUrl,
                        width: 90.r,
                        height: 90.r,
                        borderRadius: 100.r,
                      ),
                      if (isUploading)
                        Container(
                          width: 90.r,
                          height: 90.r,
                          decoration: const BoxDecoration(
                            color: Colors.black45,
                            shape: BoxShape.circle,
                          ),
                          child: const CircularProgressIndicator(
                            color: Colors.white,
                          ),
                        ),
                    ],
                  );
                },
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(999.r),
                    onTap: () {
                      ImagePickerHelper.showImageSourceBottomSheet(
                        context: context,
                        onImagePicked: (pickedFile) {
                          context.read<ProfileCubit>().uploadProfilePhoto(
                            pickedFile,
                          );
                        },
                      );
                    },
                    child: Container(
                      padding: EdgeInsets.all(6.r),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Icon(
                        Icons.camera_alt_outlined,
                        size: 18.r,
                        color: kPrimaryColor,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 4.h),
        BlocBuilder<ProfileCubit, ProfileState>(
          builder: (context, state) {
            final name = state is ProfileLoaded
                ? state.response.userName
                : context.read<AppCubit>().state.user?.userName ?? 'Not Found';
            return Text(
              name,
              style: FontStyles.textStyle16.copyWith(
                fontWeight: FontWeight.w600,
                color: textColor,
              ),
            );
          },
        ),
        SizedBox(height: 4.h),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 2.h),
          decoration: BoxDecoration(
            color: style.backgroundColor,
            borderRadius: BorderRadius.circular(20.r),
            border: Border.all(color: style.borderColor),
          ),
          child: Text(
            adhdLevel ?? 'notSelected',
            style: FontStyles.textStyle12.copyWith(
              color: style.textColor,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
}
