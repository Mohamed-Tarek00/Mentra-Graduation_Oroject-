import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mentra/core/constant.dart';
import 'package:mentra/core/utils/font_styles.dart';
import 'package:mentra/core/utils/task_date_formatter.dart';
import 'package:mentra/core/widgets/icon_button_widget.dart';

class TaskCard extends StatelessWidget {
  const TaskCard({
    super.key,
    required this.isCompleted,
    required this.taskName,
    this.toggleTask,
    this.deleteTask,
    required this.taskDate,
  });
  final bool isCompleted;
  final String taskName;
  final DateTime taskDate;
  final void Function()? toggleTask;
  final void Function()? deleteTask;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.symmetric(horizontal: 24.w, vertical: 8.h),
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16.r),
        border: BoxBorder.all(color: Color(0xffC7C7CC)),
        color: Colors.transparent,
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: toggleTask,
            child: AnimatedContainer(
              duration: Duration(milliseconds: 350),
              width: 24.r,
              height: 24.r,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: BoxBorder.all(color: Color(0xffC7C7CC)),
                color: isCompleted ? kPrimaryColor : Colors.transparent,
              ),
              child: Icon(Icons.check, color: Colors.white, size: 20),
            ),
          ),
          SizedBox(width: 16.w),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  taskName,
                  style: FontStyles.textStyle16.copyWith(
                    fontWeight: FontWeight.w400,
                    color: isCompleted ? Color(0xff8E8E93) : textColor,
                    decoration: isCompleted
                        ? TextDecoration.lineThrough
                        : TextDecoration.none,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 4.h),
                Text(
                    formatTaskDate(taskDate),
                  style: FontStyles.textStyle10.copyWith(
                    color: Color(0xff404043).withOpacity(.8),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox.shrink(),
          IconButtonWidget(
            iconPath: isCompleted
                ? 'assets/icons/notification-off.svg'
                : 'assets/icons/notification.svg',
            backgroundColor: isCompleted
                ? Colors.transparent
                : Color(0xffFFF8EB),
          ),
          SizedBox(width: 4.w),
          IconButtonWidget(
            onTap: deleteTask,
            iconPath: 'assets/icons/delete_icon.svg',
            backgroundColor: Color(0xffFFF8EB),
          ),
        ],
      ),
    );
  }
}
