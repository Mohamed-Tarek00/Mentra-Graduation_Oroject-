import 'package:get_it/get_it.dart';
import 'package:mentra/app/app_cubit/app_cubit.dart';
import 'package:mentra/core/utils/api_service.dart';
import 'package:mentra/core/utils/app_preferences.dart';
import 'package:mentra/features/profile/data/data_source/profile_data_source.dart';
import 'package:mentra/features/profile/data/repo_impl/profile_repo_impl.dart';
import 'package:mentra/features/profile/domain/repo/profile_repo.dart';
import 'package:mentra/features/profile/domain/usecases/profile_usecase.dart';
import 'package:mentra/features/profile/domain/usecases/upload_profile_photo_use_case.dart';
import 'package:mentra/features/profile/presentation/cubits/profile_cubit/profile_cubit.dart';

void profileDependencies(GetIt getIt) {
  getIt.registerLazySingleton<ProfileDataSource>(
    () => ProfileDataSourceImpl(getIt<ApiService>()),
  );

  getIt.registerLazySingleton<ProfileRepo>(
    () => ProfileRepoImpl(getIt<ProfileDataSource>()),
  );

  getIt.registerLazySingleton<ProfileUsecase>(
    () => ProfileUsecase(getIt<ProfileRepo>()),
  );
  // getIt.registerLazySingleton<UploadProfilePhotoUseCase>(
  //   UploadProfilePhotoUseCase(getIt<ProfileRepo>());
  // );
  getIt.registerLazySingleton<ProfileCubit>(
    () => ProfileCubit(
      getIt<ProfileUsecase>(),
      UploadProfilePhotoUseCase(getIt<ProfileRepo>()),
      getIt<AppPreferences>(),
      getIt<AppCubit>()
    ),
  );
}
