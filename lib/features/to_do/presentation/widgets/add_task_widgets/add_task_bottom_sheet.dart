import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mentra/core/utils/font_styles.dart';
import 'package:mentra/features/to_do/domain/entities/create_task_entity.dart';
import 'package:mentra/features/to_do/presentation/cubits/task_calendar_cubit/task_calendar_cubit.dart';
import 'package:mentra/features/to_do/presentation/cubits/task_calendar_cubit/task_calendar_state.dart';
import 'package:mentra/features/to_do/presentation/cubits/task_cubit/task_cubit.dart';
import 'package:mentra/features/to_do/presentation/widgets/add_task_widgets/add_task_section.dart';
import 'package:mentra/features/to_do/presentation/widgets/add_task_widgets/calendar_section.dart';
import 'package:mentra/features/to_do/presentation/widgets/add_task_widgets/date_section.dart';
import 'package:mentra/features/to_do/presentation/widgets/add_task_widgets/add_task_header.dart';
import 'package:mentra/features/to_do/presentation/widgets/add_task_widgets/reminder_section.dart';
import 'package:mentra/features/to_do/presentation/widgets/add_task_widgets/task_info.dart';
import 'package:intl/intl.dart';
import 'package:mentra/features/to_do/presentation/widgets/add_task_widgets/time_section.dart';

class AddTaskBottomSheet extends StatefulWidget {
  const AddTaskBottomSheet({super.key});

  @override
  State<AddTaskBottomSheet> createState() => _AddTaskBottomSheetState();
}

class _AddTaskBottomSheetState extends State<AddTaskBottomSheet> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _dateController = TextEditingController();
  final _scrollController = ScrollController();
  final _timeController = TextEditingController();

  String selectedTime = 'At start';
  int reminderValue = 0;
  bool isRemindMe = false;

  @override
  void initState() {
    super.initState();

    _scrollController.addListener(() {
      if (_scrollController.position.userScrollDirection ==
          ScrollDirection.reverse) {
        context.read<TaskCalendarCubit>().collapse();
      }
    });
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _dateController.dispose();
    _timeController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _submitTask() {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final cubit = context.read<TasksCubit>();

    if (cubit.state.isAdding) return;

    final calendarState = context.read<TaskCalendarCubit>().state;

    if (calendarState.dueDate == null) return;

    cubit.addTask(
      CreateTaskEntity(
        title: _titleController.text.trim(),
        description: _descriptionController.text.trim(),
        dueDate: calendarState.dueDate!,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Padding(
        padding: EdgeInsets.only(
          left: 24.w,
          right: 24.w,
          top: 24.h,
          bottom: MediaQuery.of(context).viewInsets.bottom + 24.h,
        ),
        child: GestureDetector(
          onTap: () => FocusScope.of(context).unfocus(),
          child: SingleChildScrollView(
            controller: _scrollController,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const AddTaskHeader(),
                SizedBox(height: 24.h),
                TaskInfoSection(
                  titleController: _titleController,
                  descriptionController: _descriptionController,
                ),
                SizedBox(height: 16.h),
                DateSection(controller: _dateController),
                SizedBox(height: 8.h),
                BlocBuilder<TaskCalendarCubit, TaskCalendarState>(
                  builder: (context, state) {
                    final monthText = DateFormat.yMMM().format(
                      state.focusedDay,
                    );
                    return Row(
                      children: [
                        Text(
                          monthText,
                          style: FontStyles.textStyle12.copyWith(
                            color: const Color(0xff404043),
                          ),
                        ),
                        const Spacer(),
                        IconButton(
                          onPressed: () =>
                              context.read<TaskCalendarCubit>().previousMonth(),
                          icon: const Icon(Icons.arrow_back_ios),
                        ),

                        IconButton(
                          onPressed: () =>
                              context.read<TaskCalendarCubit>().nextMonth(),
                          icon: const Icon(Icons.arrow_forward_ios),
                        ),
                      ],
                    );
                  },
                ),
                SizedBox(height: 8.h),
                CalendarSection(),
                SizedBox(height: 16.h),
                TimeSection(timeController: _timeController),
                SizedBox(height: 16.h),
                ReminderSection(
                  isRemindMe: isRemindMe,
                  selectedTime: selectedTime,
                  reminderValue: reminderValue,
                  onToggle: (v) {
                    setState(() {
                      isRemindMe = v;
                    });
                  },
                  onTimeChange: (value) {
                    setState(() => selectedTime = value);
                  },
                  onValueChange: (value) {
                    setState(() => reminderValue = value);
                  },
                ),
                SizedBox(height: 16.h),
                AddTaskSection(onTap: _submitTask),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
