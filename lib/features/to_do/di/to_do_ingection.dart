import 'package:get_it/get_it.dart';
import 'package:mentra/core/utils/api_service.dart';
import 'package:mentra/features/to_do/data/data_source/to_do_data_source.dart';
import 'package:mentra/features/to_do/data/repo_impl/to_do_repo_impl.dart';
import 'package:mentra/features/to_do/domain/repo/to_do_repo.dart';
import 'package:mentra/features/to_do/domain/useCases/add_task_use_case.dart';
import 'package:mentra/features/to_do/domain/useCases/delete_task_use_case.dart';
import 'package:mentra/features/to_do/domain/useCases/get_my_tasks_use_case.dart';
import 'package:mentra/features/to_do/domain/useCases/toggle_task_use_case.dart';
import 'package:mentra/features/to_do/presentation/cubits/task_calendar_cubit/task_calendar_cubit.dart';
import 'package:mentra/features/to_do/presentation/cubits/task_cubit/task_cubit.dart';
import 'package:mentra/features/to_do/presentation/cubits/task_filter_cubit/task_filter_cubit.dart';

void ToDoDependencies(GetIt getIt) {
  getIt.registerLazySingleton<ToDoDataSource>(
    () => ToDoDataSourceImpl(getIt<ApiService>()),
  );
  getIt.registerLazySingleton<ToDoRepo>(
    () => ToDoRepoImpl(getIt<ToDoDataSource>()),
  );
  getIt.registerLazySingleton<AddTaskUseCase>(
    () => AddTaskUseCase(getIt<ToDoRepo>()),
  );
  getIt.registerLazySingleton<GetMyTasksUseCase>(
    () => GetMyTasksUseCase(getIt<ToDoRepo>()),
  );
  getIt.registerLazySingleton<ToggleTaskUseCase>(
    () => ToggleTaskUseCase(getIt<ToDoRepo>()),
  );
  getIt.registerLazySingleton<DeleteTaskUseCase>(
    () => DeleteTaskUseCase(getIt<ToDoRepo>()),
  );

  getIt.registerLazySingleton<TasksCubit>(
    () => TasksCubit(
      getIt<GetMyTasksUseCase>(),
      getIt<AddTaskUseCase>(),
      getIt<DeleteTaskUseCase>(),
      getIt<ToggleTaskUseCase>(),
    ),
  );

  getIt.registerLazySingleton<TaskCalendarCubit>(() => TaskCalendarCubit());
  getIt.registerLazySingleton<TaskFilterCubit>(() => TaskFilterCubit());
}
