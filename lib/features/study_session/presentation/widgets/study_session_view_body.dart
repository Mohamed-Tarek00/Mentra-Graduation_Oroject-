import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:mentra/app/di.dart';
import 'package:mentra/app/router/app_router_names.dart';
import 'package:mentra/core/constant.dart';
import 'package:mentra/core/utils/app_preferences.dart';
import 'package:mentra/core/utils/font_styles.dart';
import 'package:mentra/features/study_session/presentation/cubits/document_cubit/document_cubit.dart';
import 'package:mentra/features/study_session/presentation/cubits/study_session_cubit/study_session_cubit.dart';
import 'package:mentra/features/study_session/presentation/cubits/timer_cubit/timer_cubit.dart';
import 'package:mentra/features/chat/presentation/widgets/chat_floating_button.dart';
import 'package:mentra/features/study_session/presentation/widgets/highlight_section.dart';
import 'package:mentra/features/study_session/presentation/widgets/quiz_section.dart';
import 'package:mentra/features/study_session/presentation/widgets/session_tabs.dart';
import 'package:mentra/features/study_session/presentation/widgets/show_end_session_sheet.dart';
import 'package:mentra/features/study_session/presentation/widgets/study_timer.dart';
import 'package:mentra/features/study_session/presentation/widgets/summary_section.dart';
import 'package:mentra/features/study_session/domain/entities/quiz_question_entity.dart';

class StudySessionViewBody extends StatefulWidget {
  final int documentId;

  const StudySessionViewBody({super.key, required this.documentId});

  @override
  State<StudySessionViewBody> createState() => _StudySessionViewBodyState();
}

class _StudySessionViewBodyState extends State<StudySessionViewBody> {
  late PageController pageController;

  @override
  void initState() {
    super.initState();
    pageController = PageController();
    _initializeUserTimer();

    context.read<DocumentCubit>().fetchDocumentData(widget.documentId);
  }

  Future<void> _initializeUserTimer() async {
    final appPreferences = getIt<AppPreferences>();
    final userSettings = await appPreferences.getUserSettings();
    final int studyTime = userSettings?.studyTime ?? 25;

    if (mounted) {
      context.read<TimerCubit>().init(studyTime);
      context.read<TimerCubit>().start();
    }
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<StudySessionCubit, StudySessionState>(
      builder: (context, sessionState) {
        final cubit = context.read<StudySessionCubit>();
        final showBottomWidgets = sessionState.currentIndex != 2;

        return Padding(
          padding: primaryScreensPadding,
          child: Column(
            children: [
              SessionTabs(
                onTabChanged: (index) {
                  cubit.changeTab(index);
                  pageController.animateToPage(
                    index,
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                  );
                },
              ),
              SizedBox(height: 24.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Your progress', style: FontStyles.textStyle14),
                  Text(
                    '${sessionState.currentIndex + 1}/3',
                    style: FontStyles.textStyle14.copyWith(
                      color: kPrimaryColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 8.h),
              LinearProgressIndicator(
                minHeight: 4.h,
                value: (sessionState.currentIndex + 1) / 3,
                backgroundColor: const Color(0xffE7E7E7),
                color: kPrimaryColor,
              ),
              SizedBox(height: 24.h),
              Expanded(
                child: Stack(
                  children: [
                    BlocBuilder<DocumentCubit, DocumentState>(
                      builder: (context, docState) {
                        bool isLoading = docState is DocumentLoading;
                        bool isStreaming = false;

                        String summary = "";
                        List<String> highlights = [];
                        List<QuizQuestionEntity> quizQuestions = [];

                        if (docState is DocumentDataState) {
                          summary = docState.summary;
                          highlights = docState.highlights;
                          quizQuestions = docState.quizQuestions;
                          isStreaming = docState.isStreaming;
                        }

                        return PageView(
                          controller: pageController,
                          onPageChanged: cubit.changeTab,
                          children: [
                            SingleChildScrollView(
                              padding: EdgeInsets.only(bottom: 200.h),
                              child: SummarySection(
                                documentId: widget.documentId,
                                text: summary,
                                isLoading:
                                    isLoading ||
                                    (summary.isEmpty && isStreaming),
                              ),
                            ),
                            SingleChildScrollView(
                              padding: EdgeInsets.only(bottom: 200.h),
                              child: HighlightSection(
                                highlights: highlights,
                                isLoading:
                                    isLoading ||
                                    (highlights.isEmpty && isStreaming),
                              ),
                            ),
                            SingleChildScrollView(
                              child: QuizSection(
                                quizQuestions: quizQuestions,
                                isLoading:
                                    isLoading ||
                                    (quizQuestions.isEmpty && isStreaming),
                              ),
                            ),
                          ],
                        );
                      },
                    ),

                    if (showBottomWidgets)
                      Positioned(
                        left: 0,
                        right: 0,
                        bottom: 0,
                        child: Container(
                          padding: EdgeInsets.only(top: 32.h),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                kScaffoldColor.withOpacity(0.0),
                                kScaffoldColor.withOpacity(0.8),
                                kScaffoldColor,
                                kScaffoldColor,
                              ],
                              stops: const [0.0, 0.3, 0.6, 1.0],
                            ),
                          ),
                          child: SafeArea(
                            top: false,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Align(
                                  alignment: Alignment.centerRight,
                                  child: ChatFloatingButton(
                                    onTap: () => context.push(
                                      AppRouterNames.chatView,
                                      extra: widget.documentId,
                                    ),
                                  ),
                                ),
                                SizedBox(height: 12.h),
                                BlocBuilder<TimerCubit, TimerState>(
                                  builder: (context, timerState) {
                                    return StudyTimer(
                                      time: timerState.formattedTime,
                                      progress: timerState.totalSeconds == 0
                                          ? 0
                                          : timerState.progress,
                                      isRunning: timerState.isRunning,
                                      onPause: () =>
                                          context.read<TimerCubit>().toggle(),
                                      onRestart: () =>
                                          context.read<TimerCubit>().restart(),
                                      onEnd: () {
                                        showEndSessionSheet(context);
                                      },
                                    );
                                  },
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
