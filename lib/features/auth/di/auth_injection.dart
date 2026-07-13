import 'package:get_it/get_it.dart';
import 'package:mentra/core/utils/api_service.dart';
import 'package:mentra/features/auth/data/data_sources/auth_data_source.dart';
import 'package:mentra/features/auth/data/repo_impl/auth_repo_impl.dart';
import 'package:mentra/features/auth/domain/repo/auth_repo.dart';
import 'package:mentra/features/auth/domain/usecases/login_usecase.dart';
import 'package:mentra/features/auth/domain/usecases/register_usecase.dart';
import 'package:mentra/features/auth/domain/usecases/reset_password_usecase.dart';
import 'package:mentra/features/auth/presentation/cubits/login_cubit/login_cubit.dart';
import 'package:mentra/features/auth/presentation/cubits/register_cubit/register_cubit.dart';
import 'package:mentra/features/auth/presentation/cubits/reset_password_cubit/reset_password_cubit.dart';

void authDependencies(GetIt getIt) {
  getIt.registerLazySingleton<AuthDataSource>(
    () => AuthDataSourceImpl(getIt<ApiService>()),
  );

  getIt.registerLazySingleton<AuthRepo>(
    () => AuthRepoImpl(getIt<AuthDataSource>()),
  );

  getIt.registerLazySingleton<LoginUsecase>(
    () => LoginUsecase(getIt<AuthRepo>()),
  );

  getIt.registerLazySingleton<RegisterUsecase>(
    () => RegisterUsecase(getIt<AuthRepo>()),
  );

  getIt.registerLazySingleton<ResetPasswordUsecase>(
    () => ResetPasswordUsecase(getIt<AuthRepo>()),
  );

  getIt.registerFactory<LoginCubit>(() => LoginCubit(getIt<LoginUsecase>()));

  getIt.registerFactory<RegisterCubit>(
    () => RegisterCubit(getIt<RegisterUsecase>()),
  );

  getIt.registerFactory<ResetPasswordCubit>(
    () => ResetPasswordCubit(getIt<ResetPasswordUsecase>()),
  );
}
