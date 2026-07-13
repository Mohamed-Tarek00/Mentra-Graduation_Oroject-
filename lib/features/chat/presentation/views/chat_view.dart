import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mentra/app/di.dart';
import 'package:mentra/core/constant.dart';
import 'package:mentra/core/utils/font_styles.dart';
import 'package:mentra/features/chat/presentation/cubit/cubit/chat_cubit.dart';
import 'package:mentra/features/chat/presentation/widgets/chat_view_body.dart';

class ChatView extends StatelessWidget {
  const ChatView({super.key, required this.documentId});
  final int documentId;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<ChatCubit>()..startChat(documentId),
      child: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Scaffold(
          backgroundColor: kScaffoldColor,
          appBar: AppBar(
            actionsPadding: EdgeInsets.only(right: 8.w),
            backgroundColor: kScaffoldColor,
            automaticallyImplyLeading: false,
            elevation: 0,
            scrolledUnderElevation: 0,
            centerTitle: true,
            title: Text('Mentra', style: FontStyles.textStyle24),
            actions: [
              IconButton(
                icon: Icon(Icons.close, color: Colors.black87, size: 24.r),
                onPressed: () => Navigator.pop(context),
              ),
            ],
          ),
          body: SafeArea(child: ChatViewBody(documentId: documentId)),
        ),
      ),
    );
  }
}
