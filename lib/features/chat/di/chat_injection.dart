import 'package:get_it/get_it.dart';
import 'package:mentra/core/utils/api_service.dart';
import 'package:mentra/features/chat/data/remote_data_source/chat_data_source.dart';
import 'package:mentra/features/chat/data/repo_impl/chat_repo_impl.dart';
import 'package:mentra/features/chat/domain/repo/chat_repo.dart';
import 'package:mentra/features/chat/domain/usecase/send_message_usecase.dart';
import 'package:mentra/features/chat/domain/usecase/start_chat_usecase.dart';
import 'package:mentra/features/chat/presentation/cubit/cubit/chat_cubit.dart';

void chatDependencies(GetIt getIt) {
  getIt.registerLazySingleton<ChatDataSource>(
    () => ChatDataSourceImpl(getIt<ApiService>()),
  );

  getIt.registerLazySingleton<ChatRepo>(
    () => ChatRepoImpl(getIt<ChatDataSource>()),
  );
  getIt.registerLazySingleton<StartChatUsecase>(
    () => StartChatUsecase(getIt<ChatRepo>()),
  );
  getIt.registerLazySingleton<SendMessageUsecase>(
    () => SendMessageUsecase(getIt<ChatRepo>()),
  );
  getIt.registerLazySingleton<ChatCubit>(
    () => ChatCubit(getIt<StartChatUsecase>(), getIt<SendMessageUsecase>()),
  );
}
