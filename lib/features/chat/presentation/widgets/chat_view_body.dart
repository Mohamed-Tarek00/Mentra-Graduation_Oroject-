import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mentra/features/chat/presentation/cubit/cubit/chat_cubit.dart';
import 'package:mentra/features/chat/presentation/widgets/chat_input_section.dart';
import 'package:mentra/features/chat/presentation/widgets/chat_list_section.dart';

class ChatViewBody extends StatelessWidget {
  const ChatViewBody({super.key, required this.documentId});
  final int documentId;

  @override
  Widget build(BuildContext context) {
    return BlocListener<ChatCubit, ChatState>(
      listener: (context, state) {
        if (state is ChatError) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.message)));
        }
      },
      child: Column(
        children: [
          const Expanded(child: ChatListSection()),
          const ChatInputSection(),
        ],
      ),
    );
  }
}
