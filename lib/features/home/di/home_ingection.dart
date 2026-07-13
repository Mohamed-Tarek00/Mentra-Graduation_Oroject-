import 'package:get_it/get_it.dart';
import 'package:mentra/core/utils/api_service.dart';
import 'package:mentra/features/home/data/data_source/home_data_source.dart';
import 'package:mentra/features/home/data/repo_impl/home_repo_impl.dart';
import 'package:mentra/features/home/domain/repo/home_repo.dart';
import 'package:mentra/features/home/domain/usecases/upload_file_usecase.dart';
import 'package:mentra/features/home/presentation/cubits/upload_file_cubit/upload_file_cubit.dart';

void homeDependencies(GetIt getIt) {
  getIt.registerLazySingleton<HomeDataSource>(
    () => HomeDataSourceImpl(getIt<ApiService>()),
  );

  getIt.registerLazySingleton<HomeRepo>(
    () => HomeRepoImpl(getIt<HomeDataSource>()),
  );

  getIt.registerLazySingleton<UploadFileUsecase>(
    () => UploadFileUsecase(getIt<HomeRepo>()),
  );

  getIt.registerLazySingleton<UploadFileCubit>(
    () => UploadFileCubit(getIt<UploadFileUsecase>()),
  );

}
