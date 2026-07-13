import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mentra/app/di.dart';
import 'package:mentra/core/constant.dart';
import 'package:mentra/features/study_session/presentation/cubits/study_session_cubit/study_session_cubit.dart';
import 'package:mentra/features/study_session/presentation/cubits/document_cubit/document_cubit.dart';
import 'package:mentra/features/study_session/presentation/cubits/timer_cubit/timer_cubit.dart';
import 'package:mentra/features/study_session/presentation/widgets/study_session_view_body.dart';

class StudySessionView extends StatelessWidget {
  const StudySessionView({super.key, required this.documentId, });
   final int documentId;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => getIt<StudySessionCubit>()),
        BlocProvider(create: (context) => getIt<DocumentCubit>()),
        BlocProvider(create: (context) => getIt<TimerCubit>()),
      ],
      child: Scaffold(
        backgroundColor: kScaffoldColor,
        body: SafeArea(child: StudySessionViewBody(
          documentId: documentId
          )),
      ),
    );
  }
}
