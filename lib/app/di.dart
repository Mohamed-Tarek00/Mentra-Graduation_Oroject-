import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:mentra/app/app_cubit/app_cubit.dart';
import 'package:mentra/core/utils/api_service.dart';
import 'package:mentra/core/utils/app_preferences.dart';
import 'package:mentra/core/utils/dio_helper.dart';
import 'package:mentra/features/auth/di/auth_injection.dart';
import 'package:mentra/features/chat/di/chat_injection.dart';
import 'package:mentra/features/home/di/home_ingection.dart';
import 'package:mentra/features/profile/di/profile_injection.dart';
import 'package:mentra/features/profile/domain/usecases/profile_usecase.dart';
import 'package:mentra/features/quiz/di/quiz_ingection.dart';
import 'package:mentra/app/root/cubit/root_cubit.dart';
import 'package:mentra/features/study_session/di/study_session_injection.dart';
import 'package:mentra/features/to_do/di/to_do_ingection.dart';
import 'package:mentra/features/user_settings/di/user_settings_inhection.dart';
import 'package:mentra/features/user_settings/domain/use_case/user_settings_use_case.dart';

import 'package:shared_preferences/shared_preferences.dart';

final getIt = GetIt.instance;

Future<void> setupServiceLocator() async {
  final prefs = await SharedPreferences.getInstance();
  getIt.registerLazySingleton<SharedPreferences>(() => prefs);
  getIt.registerLazySingleton<AppPreferences>(() => AppPreferences(getIt()));
  final dio = DioHelper().createDio();
  getIt.registerLazySingleton<Dio>(() => dio);
  getIt.registerLazySingleton<ApiService>(() => ApiService(getIt()));

  getIt.registerLazySingleton<AppCubit>(
    () => AppCubit(
      getIt<AppPreferences>(),
      getIt<ProfileUsecase>(),
      getIt<UserSettingsUseCase>(),
    ),
  );
  getIt.registerLazySingleton<RootCubit>(() => RootCubit());

  authDependencies(getIt);
  quizDependencies(getIt);
  profileDependencies(getIt);
  homeDependencies(getIt);
  ToDoDependencies(getIt);
  studySessionDependencies(getIt);
  userSettingsDependencies(getIt);
  chatDependencies(getIt);
}
