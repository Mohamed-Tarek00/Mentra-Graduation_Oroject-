import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mentra/core/widgets/snack_bar_helper.dart';
import 'package:mentra/features/home/presentation/cubits/upload_file_cubit/upload_file_cubit.dart';
import 'package:mentra/features/home/presentation/widgets/init_upload_card.dart';
import 'package:mentra/features/home/presentation/widgets/loading_upload_card.dart';
import 'package:mentra/features/home/presentation/widgets/success_upload_file.dart';

class UploadContentCard extends StatelessWidget {
  const UploadContentCard({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<UploadFileCubit, UploadFileState>(
      listener: (context, state) {
        if (state is UploadFileFailure) {
          SnackBarHelper.showFailure(context, message: 'Something Went Wrong');
        }
      },
      builder: (context, state) {
        return Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24.r),
            border: Border.all(color: const Color(0xFFC7C7CC), width: 1),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(.08),
                blurRadius: 18,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 450),
            switchInCurve: Curves.easeOut,
            switchOutCurve: Curves.easeIn,
            transitionBuilder: (child, animation) {
              return FadeTransition(
                opacity: animation,
                child: SlideTransition(
                  position: Tween<Offset>(
                    begin: const Offset(0, .15),
                    end: Offset.zero,
                  ).animate(animation),
                  child: child,
                ),
              );
            },
            child: _buildState(context, state),
          ),
        );
      },
    );
  }

  Widget _buildState(BuildContext context, UploadFileState state) {
    if (state is UploadFileLoading) {
      return const LoadingUploadCard(key: ValueKey('loading'));
    }
    if (state is UploadFileSuccess) {
      return SuccessUploadFile(
        key: const ValueKey('success'),
        fileName: state.response.fileName,
      );
    }
    return InitUploadCard(
      key: const ValueKey('initial'),
      ontap: () async {
        final result = await FilePicker.platform.pickFiles();

        if (result != null && result.files.single.path != null) {
          final file = File(result.files.single.path!);

          context.read<UploadFileCubit>().pickAndUploadFile(file);
        }
      },
    );
  }
}
