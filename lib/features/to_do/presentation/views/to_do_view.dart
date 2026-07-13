import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mentra/app/di.dart';
import 'package:mentra/core/constant.dart';
import 'package:mentra/features/to_do/presentation/cubits/task_calendar_cubit/task_calendar_cubit.dart';
import 'package:mentra/features/to_do/presentation/cubits/task_cubit/task_cubit.dart';
import 'package:mentra/features/to_do/presentation/cubits/task_filter_cubit/task_filter_cubit.dart';
import 'package:mentra/features/to_do/presentation/widgets/add_task_widgets/add_task_bottom_sheet.dart';
import 'package:mentra/features/to_do/presentation/widgets/todo_widgets/to_do_view_body.dart';

class ToDoView extends StatelessWidget {
  const ToDoView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<TaskFilterCubit>(),
      child: Scaffold(
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              ),

              builder: (_) {
                return MultiBlocProvider(
                  providers: [
                    BlocProvider.value(value: context.read<TasksCubit>()),
                    BlocProvider(create: (_) => getIt<TaskCalendarCubit>()),
                  ],
                  child: FractionallySizedBox(
                    heightFactor: .65,
                    child: AddTaskBottomSheet(),
                  ),
                );
              },
            );
          },

          backgroundColor: kPrimaryColor,
          foregroundColor: Colors.white,
          child: const Icon(Icons.add_rounded),
        ),

        backgroundColor: kScaffoldColor,
        body: const SafeArea(child: ToDoViewBody()),
      ),
    );
  }
}
