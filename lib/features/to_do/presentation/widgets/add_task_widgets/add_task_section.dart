import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:mentra/core/widgets/custom_button.dart';
import 'package:mentra/core/widgets/snack_bar_helper.dart';
import 'package:mentra/features/to_do/presentation/cubits/task_cubit/task_cubit.dart';
import 'package:mentra/features/to_do/presentation/cubits/task_cubit/task_state.dart';

class AddTaskSection extends StatelessWidget {
  const AddTaskSection({super.key, this.onTap});

  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<TasksCubit, TasksState>(
      listener: (context, state) {
        if (!state.isAdding && state.error == null) {
          context.pop(); // close bottom sheet
        }

        if (state.error != null) {
          SnackBarHelper.showFailure(context, message: state.error!);
        }
      },

      builder: (context, state) {
        return CustomButton(
          title: state.isAdding ? 'Adding...' : 'Add Task',
          onTap: onTap,
        );
      },
    );
  }
}
