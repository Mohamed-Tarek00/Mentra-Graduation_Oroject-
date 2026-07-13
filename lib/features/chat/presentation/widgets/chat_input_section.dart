import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:mentra/core/constant.dart';
import 'package:mentra/core/utils/font_styles.dart';
import 'package:mentra/features/chat/presentation/cubit/cubit/chat_cubit.dart';

class ChatInputSection extends StatefulWidget {
  const ChatInputSection({super.key});

  @override
  State<ChatInputSection> createState() => _ChatInputSectionState();
}

class _ChatInputSectionState extends State<ChatInputSection>
    with TickerProviderStateMixin {
  bool isExpanded = false;
  final TextEditingController _messageController = TextEditingController();

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  void _sendMessage(BuildContext context) {
    final text = _messageController.text.trim();
    if (text.isNotEmpty) {
      context.read<ChatCubit>().sendMessage(text);
      _messageController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ChatCubit, ChatState>(
      builder: (context, state) {
        final isTyping = (state is ChatMessagesUpdated && state.isTyping);

        return Container(
          padding: EdgeInsets.only(
            left: 16.w,
            right: 16.w,
            top: 12.h,
            bottom: 24.h,
          ),
          decoration: const BoxDecoration(color: Colors.white),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Quick Actions',
                    style: FontStyles.textStyle14.copyWith(
                      color: textColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        isExpanded = !isExpanded;
                      });
                    },
                    child: AnimatedRotation(
                      duration: const Duration(milliseconds: 300),
                      turns: isExpanded ? 0.5 : 0,
                      child: Icon(
                        Icons.keyboard_arrow_down,
                        color: textColor,
                        size: 24.r,
                      ),
                    ),
                  ),
                ],
              ),

              AnimatedSize(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
                child: isExpanded
                    ? Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 20.h),
                          Text(
                            'Suggested',
                            style: FontStyles.textStyle12.copyWith(
                              color: textColor,
                            ),
                          ),
                          SizedBox(height: 12.h),
                          SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            physics: const BouncingScrollPhysics(),
                            child: Row(
                              children: [
                                _buildSuggestedButton(
                                  iconWidget: Text(
                                    '⏰',
                                    style: TextStyle(fontSize: 16.sp),
                                  ),
                                  label: 'Study schedule',
                                  onTap: () {
                                    if (!isTyping) {
                                      _messageController.text =
                                          'Study schedule';
                                      _sendMessage(context);
                                    }
                                  },
                                ),
                                SizedBox(width: 8.w),
                                _buildSuggestedButton(
                                  iconWidget: Icon(
                                    Icons.sync_outlined,
                                    size: 18.r,
                                    color: textColor,
                                  ),
                                  label: 'Help with focus',
                                  onTap: () {
                                    if (!isTyping) {
                                      _messageController.text =
                                          'Help with focus';
                                      _sendMessage(context);
                                    }
                                  },
                                ),
                                SizedBox(width: 8.w),
                                _buildSuggestedButton(
                                  iconWidget: Text(
                                    '💡',
                                    style: TextStyle(fontSize: 16.sp),
                                  ),
                                  label: 'Learning tips',
                                  onTap: () {
                                    if (!isTyping) {
                                      _messageController.text = 'Learning tips';
                                      _sendMessage(context);
                                    }
                                  },
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 16.h),
                          Text(
                            'Quick Replies',
                            style: FontStyles.textStyle12.copyWith(
                              color: textColor,
                            ),
                          ),
                          SizedBox(height: 12.h),
                          SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            physics: const BouncingScrollPhysics(),
                            child: Row(
                              children: [
                                _buildQuickReplyButton(
                                  label: 'Yes, please!',
                                  onTap: () {
                                    if (!isTyping) {
                                      _messageController.text = 'Yes, please!';
                                      _sendMessage(context);
                                    }
                                  },
                                ),
                                SizedBox(width: 8.w),
                                _buildQuickReplyButton(
                                  label: 'Tell me more',
                                  onTap: () {
                                    if (!isTyping) {
                                      _messageController.text = 'Tell me more';
                                      _sendMessage(context);
                                    }
                                  },
                                ),
                                SizedBox(width: 8.w),
                                _buildQuickReplyButton(
                                  label: 'Not right now',
                                  onTap: () {
                                    if (!isTyping) {
                                      _messageController.text = 'Not right now';
                                      _sendMessage(context);
                                    }
                                  },
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 20.h),
                        ],
                      )
                    : const SizedBox.shrink(),
              ),

              SizedBox(height: 24.h),

              Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 48.h,
                      child: TextField(
                        controller: _messageController,
                        enabled: !isTyping, 
                        cursorColor: kPrimaryColor,
                        cursorHeight: 20,
                        textAlignVertical: TextAlignVertical.center,
                        onSubmitted: (_) =>
                            _sendMessage(context), // الإرسال من الكيبورد
                        decoration: InputDecoration(
                          hintText: isTyping
                              ? 'Mentra is typing....'
                              : 'Type your message....',
                          hintStyle: FontStyles.textStyle12.copyWith(
                            color: textGrey,
                          ),
                          filled: true,
                          fillColor: Colors.white,
                          contentPadding: EdgeInsets.symmetric(
                            horizontal: 20.w,
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(24.r),
                            borderSide: BorderSide(color: strokeColor),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(24.r),
                            borderSide: BorderSide(color: kPrimaryColor),
                          ),
                          disabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(24.r),
                            borderSide: BorderSide(color: Colors.grey.shade300),
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 12.w),
                  GestureDetector(
                    onTap: isTyping ? null : () => _sendMessage(context),
                    child: Container(
                      padding: EdgeInsets.all(8.r),
                      decoration: BoxDecoration(
                        color: isTyping ? Colors.grey.shade400 : kPrimaryColor,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.08),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: SvgPicture.asset('assets/icons/tabler_send.svg'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSuggestedButton({
    required Widget iconWidget,
    required String label,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8.r),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            iconWidget,
            SizedBox(width: 6.w),
            Text(
              label,
              style: FontStyles.textStyle12.copyWith(
                color: textColor,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickReplyButton({
    required String label,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20.r),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24.r),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Text(
          label,
          style: FontStyles.textStyle12.copyWith(
            color: textColor,
            fontWeight: FontWeight.w400,
          ),
        ),
      ),
    );
  }
}
