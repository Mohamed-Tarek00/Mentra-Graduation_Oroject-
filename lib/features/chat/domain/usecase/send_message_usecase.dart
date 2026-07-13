import 'package:dartz/dartz.dart';
import 'package:mentra/core/error/failure.dart';
import 'package:mentra/features/chat/domain/entities/chat_send_entity.dart';
import 'package:mentra/features/chat/domain/repo/chat_repo.dart';

class SendMessageUsecase {
  final ChatRepo chatRepo;

  SendMessageUsecase(this.chatRepo);

  Future<Either<Failure, ChatSendResponseEntity>> call(
    ChatSendRequestEntity request,
  ) async {
    return chatRepo.sendMessage(request);
  }
}
