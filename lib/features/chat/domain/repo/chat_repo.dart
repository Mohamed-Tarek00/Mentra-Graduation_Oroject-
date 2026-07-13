import 'package:dartz/dartz.dart';
import 'package:mentra/core/error/failure.dart';
import 'package:mentra/features/chat/domain/entities/chat_send_entity.dart';
import 'package:mentra/features/chat/domain/entities/chat_start_entity.dart';

abstract class ChatRepo {
  Future<Either<Failure, ChatStartResponseEntity>> startChat(
    ChatStartRequestEntity request,
  );
  Future<Either<Failure, ChatSendResponseEntity>> sendMessage(
    ChatSendRequestEntity request,
  );
}
