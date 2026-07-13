import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:mentra/app/router/app_router_names.dart';
import 'package:mentra/app/di.dart';
import 'package:mentra/features/auth/domain/entities/verification_flow.dart';
import 'package:mentra/features/auth/presentation/views/auth_view.dart';
import 'package:mentra/features/auth/presentation/views/forget_password_view.dart';
import 'package:mentra/features/auth/presentation/views/login_view.dart';
import 'package:mentra/features/auth/presentation/views/register_view.dart';
import 'package:mentra/features/auth/presentation/views/reset_password_view.dart';
import 'package:mentra/features/auth/presentation/views/verification_view.dart';
import 'package:mentra/features/home/presentation/cubits/upload_file_cubit/upload_file_cubit.dart';
import 'package:mentra/features/home/presentation/views/home_view.dart';
import 'package:mentra/features/insights/presentation/views/insight_view.dart';
import 'package:mentra/features/profile/presentation/cubits/profile_cubit/profile_cubit.dart';
import 'package:mentra/features/profile/presentation/views/about_mentra_view.dart';
import 'package:mentra/features/profile/presentation/views/focus_settings_view.dart';
import 'package:mentra/features/profile/presentation/views/profile_view.dart';
import 'package:mentra/features/quiz/domain/entity/user_settings.dart';
import 'package:mentra/features/quiz/presentation/cubits/quiz_cubit/quiz_cubit.dart';
import 'package:mentra/features/quiz/presentation/views/intro_quiz_view.dart';
import 'package:mentra/features/quiz/presentation/views/quiz_result_view.dart';
import 'package:mentra/features/quiz/presentation/views/quiz_view.dart';
import 'package:mentra/features/splash/presentation/views/splash_view.dart';
import 'package:mentra/features/study_session/domain/entities/quiz_question_entity.dart';
import 'package:mentra/features/chat/presentation/views/chat_view.dart';
import 'package:mentra/features/study_session/presentation/views/session_quiz_view.dart';
import 'package:mentra/features/study_session/presentation/views/study_session_view.dart';
import 'package:mentra/features/to_do/presentation/cubits/task_cubit/task_cubit.dart';
import 'package:mentra/features/to_do/presentation/views/to_do_view.dart';
import 'package:mentra/on_boarding.dart';
import 'package:mentra/app/root/root.dart';

final GlobalKey<NavigatorState> routerKey = GlobalKey<NavigatorState>();

abstract class AppRouter {
  static final GoRouter router = GoRouter(
    navigatorKey: routerKey,
    initialLocation: AppRouterNames.splashView,

    routes: <RouteBase>[
      /////// Splash
      GoRoute(
        path: AppRouterNames.splashView,
        builder: (context, state) => const SplashView(),
      ),

      ////// Onboarding
      GoRoute(
        path: AppRouterNames.onBoarding,
        builder: (context, state) => const OnBoarding(),
      ),

      ////// Auth
      GoRoute(
        path: AppRouterNames.authView,
        builder: (context, state) => const AuthView(),
      ),
      GoRoute(
        path: AppRouterNames.registerView,
        builder: (context, state) => const RegisterView(),
      ),
      GoRoute(
        path: AppRouterNames.loginView,
        builder: (context, state) => const LoginView(),
      ),
      GoRoute(
        path: AppRouterNames.forgetPasswordView,
        builder: (context, state) => const ForgetPasswordView(),
      ),
      GoRoute(
        path: AppRouterNames.verificationView,
        builder: (context, state) {
          final flow = state.extra as VerificationFlow;
          return VerificationView(flow: flow);
        },
      ),
      GoRoute(
        path: AppRouterNames.resetPassword,
        builder: (context, state) => const ResetPasswordView(),
      ),

      /////// QUIZ FLOW
      ShellRoute(
        builder: (context, state, child) {
          return child;
        },
        routes: [
          GoRoute(
            path: AppRouterNames.introQuiz,
            builder: (context, state) => const IntroQuizView(),
          ),

          GoRoute(
            path: AppRouterNames.quizView,
            builder: (context, state) {
              return BlocProvider(
                create: (_) => getIt<QuizCubit>()..loadQuiz(),
                child: const QuizView(),
              );
            },
          ),

          GoRoute(
            path: AppRouterNames.quizResult,
            builder: (context, state) {
              final result = state.extra as QuizResultEntity;
              return QuizResultView(result: result);
            },
          ),
        ],
      ),

      // ROOT
      GoRoute(
        path: AppRouterNames.root,
        builder: (context, state) {
          return MultiBlocProvider(
            providers: [
              BlocProvider.value(value: getIt<UploadFileCubit>()),
              BlocProvider(create: (_) => getIt<TasksCubit>()..init()),
              BlocProvider(create: (_) => getIt<ProfileCubit>()..getProfile()),
            ],
            child: const Root(),
          );
        },
      ),

      GoRoute(
        path: AppRouterNames.homeView,
        builder: (context, state) => const HomeView(),
      ),

      GoRoute(
        path: AppRouterNames.studySessionView,
        builder: (context, state) {
          final int id = state.extra as int;

          return StudySessionView(documentId: id);
        },
      ),
      GoRoute(
        path: AppRouterNames.sessionQuizView,
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>;

          return SessionQuizView(
            quizQuestions: extra['quizQuestions'] as List<QuizQuestionEntity>,
            quizDuration: extra['quizDuration'] as int,
          );
        },
      ),

      GoRoute(
        path: AppRouterNames.chatView,
        builder: (context, state) {
          final int id = state.extra as int;

          return ChatView(documentId: id);
        },
      ),

      GoRoute(
        path: AppRouterNames.todoView,
        builder: (context, state) => const ToDoView(),
      ),

      GoRoute(
        path: AppRouterNames.insightView,
        builder: (context, state) => const InsightView(),
      ),
      GoRoute(
        path: AppRouterNames.profileView,
        builder: (context, state) => const ProfileView(),
      ),
      GoRoute(
        path: AppRouterNames.focusSettingsView,
        builder: (context, state) => const FocusSettingsView(),
      ),
      GoRoute(
        path: AppRouterNames.aboutMentraView,
        builder: (context, state) => const AboutMentraView(),
      ),
    ],
  );
}
