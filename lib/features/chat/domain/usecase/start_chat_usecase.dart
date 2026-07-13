import 'package:dartz/dartz.dart';
import 'package:mentra/core/error/failure.dart';
import 'package:mentra/features/chat/domain/entities/chat_start_entity.dart';
import 'package:mentra/features/chat/domain/repo/chat_repo.dart';

class StartChatUsecase {
  final ChatRepo chatRepo;

  StartChatUsecase(this.chatRepo);

  Future<Either<Failure, ChatStartResponseEntity>> call(
    ChatStartRequestEntity request,
  ) async {
    return chatRepo.startChat(request);
  }
}

