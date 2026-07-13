import 'package:get_it/get_it.dart';
import 'package:mentra/core/utils/api_service.dart';
import 'package:mentra/features/user_settings/data/data_source/user_settings_data_source.dart';
import 'package:mentra/features/user_settings/data/repo_impl/user_settings_repo_impl.dart';
import 'package:mentra/features/user_settings/domain/repo/user_settings_repo.dart';
import 'package:mentra/features/user_settings/domain/use_case/user_settings_use_case.dart';
import 'package:mentra/features/user_settings/presentation/cubit/user_settings_cubit.dart';

void userSettingsDependencies(GetIt getIt) {
  getIt.registerLazySingleton<UserSettingsDataSource>(
    () => UserSettingsDataSourceImpl(getIt<ApiService>()),
  );
  getIt.registerLazySingleton<UserSettingsRepo>(
    () => UserSettingsRepoImpl(getIt<UserSettingsDataSource>()),
  );
  getIt.registerLazySingleton<UserSettingsUseCase>(
    () => UserSettingsUseCase(getIt<UserSettingsRepo>()),
  );
  getIt.registerLazySingleton<UserSettingsCubit>(
    ()=> UserSettingsCubit(getIt<UserSettingsUseCase>())
  );
}
