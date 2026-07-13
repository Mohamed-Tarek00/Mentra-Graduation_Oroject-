import 'package:get_it/get_it.dart';
import 'package:mentra/core/utils/api_service.dart';
import 'package:mentra/core/utils/app_preferences.dart';
import 'package:mentra/features/quiz/data/data_sources/quiz_data_source.dart';
import 'package:mentra/features/quiz/data/repo_impl/quiz_repo_impl.dart';
import 'package:mentra/features/quiz/domain/repo/quiz_repo.dart';
import 'package:mentra/features/quiz/domain/usecase/quiz_result_usecase.dart';
import 'package:mentra/features/quiz/domain/usecase/quiz_usecase.dart';
import 'package:mentra/features/quiz/presentation/cubits/quiz_cubit/quiz_cubit.dart';

void quizDependencies(GetIt getIt) {
  getIt.registerLazySingleton<QuizDataSource>(
    () => QuizDataSourceImpl(getIt<ApiService>()),
  );

  getIt.registerLazySingleton<QuizRepo>(
    () => QuizRepoImpl(getIt<QuizDataSource>()),
  );

  getIt.registerLazySingleton<QuizUsecase>(
    () => QuizUsecase(quizRepo: getIt<QuizRepo>()),
  );

  getIt.registerLazySingleton<QuizResultUseCase>(
    () => QuizResultUseCase(getIt<QuizRepo>()),
  );

  getIt.registerLazySingleton<QuizCubit>(
    () => QuizCubit(
      getIt<QuizUsecase>(),
      getIt<QuizResultUseCase>(),
      getIt<AppPreferences>(),
    ),
  );
}
