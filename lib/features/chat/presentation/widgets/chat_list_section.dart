import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mentra/features/chat/presentation/cubit/cubit/chat_cubit.dart';
import 'package:mentra/features/chat/presentation/widgets/bot_message_bubble.dart';
import 'package:mentra/features/chat/presentation/widgets/typing_indicator_section.dart';
import 'package:mentra/features/chat/presentation/widgets/user_message_bubble.dart';

class ChatListSection extends StatefulWidget {
  const ChatListSection({super.key});

  @override
  State<ChatListSection> createState() => _ChatListSectionState();
}

class _ChatListSectionState extends State<ChatListSection> {
  final ScrollController _scrollController = ScrollController();

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ChatCubit, ChatState>(
      listener: (context, state) {
        if (state is ChatMessagesUpdated) {
          _scrollToBottom();
        }
      },
      builder: (context, state) {
        if (state is ChatInitial || state is ChatLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        final cubit = context.read<ChatCubit>();
        final messages = cubit.messages;
        final isTyping = (state is ChatMessagesUpdated && state.isTyping);

        return ListView.builder(
          controller: _scrollController,
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
          physics: const BouncingScrollPhysics(),
          itemCount: messages.length + (isTyping ? 1 : 0),
          itemBuilder: (context, index) {
            if (index == messages.length) {
              return Padding(
                padding: EdgeInsets.only(top: 16.h),
                child: const TypingIndicatorBubble(),
              );
            }

            final msg = messages[index];
            final time = 'Now';

            return Padding(
              padding: EdgeInsets.only(top: index == 0 ? 0 : 16.h),
              child: msg.isUser
                  ? UserMessageBubble(message: msg.text, time: time)
                  : BotMessageBubble(message: msg.text, time: time),
            );
          },
        );
      },
    );
  }
}
