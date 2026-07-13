import 'package:get_it/get_it.dart';
import 'package:mentra/core/utils/api_service.dart';
import 'package:mentra/features/study_session/data/data_source/study_session_data_source.dart';
import 'package:mentra/features/study_session/data/repo_impl/study_session_repo_impl.dart';
import 'package:mentra/features/study_session/domain/repo/study_session_repo.dart';
import 'package:mentra/features/study_session/domain/usecases/document_stream_usecase.dart';
import 'package:mentra/features/study_session/presentation/cubits/document_cubit/document_cubit.dart';
import 'package:mentra/features/study_session/presentation/cubits/study_session_cubit/study_session_cubit.dart';
import 'package:mentra/features/study_session/presentation/cubits/timer_cubit/timer_cubit.dart';

void studySessionDependencies(GetIt getIt) {
  getIt.registerLazySingleton<StudySessionDataSource>(
    () => StudySessionDataSourceImpl(getIt<ApiService>()),
  );
  getIt.registerLazySingleton<StudySessionRepo>(
    () => StudySessionRepoImpl(getIt<StudySessionDataSource>()),
  );

  getIt.registerLazySingleton<DocumentStreamUsecase>(
    () => DocumentStreamUsecase(getIt<StudySessionRepo>()),
  );

  getIt.registerFactory<DocumentCubit>(
    () => DocumentCubit(getIt<DocumentStreamUsecase>()),
  );
  getIt.registerFactory<StudySessionCubit>(() => StudySessionCubit());

  getIt.registerFactory<TimerCubit>(() => TimerCubit());
}
