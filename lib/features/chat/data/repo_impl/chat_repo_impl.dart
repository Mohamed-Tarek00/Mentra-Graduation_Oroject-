import 'package:dartz/dartz.dart';
import 'package:mentra/core/error/failure.dart';
import 'package:mentra/core/utils/handle_request.dart';
import 'package:mentra/features/chat/data/models/chat_send_model.dart';
import 'package:mentra/features/chat/data/models/chat_start_model.dart';
import 'package:mentra/features/chat/data/remote_data_source/chat_data_source.dart';
import 'package:mentra/features/chat/domain/entities/chat_send_entity.dart';
import 'package:mentra/features/chat/domain/entities/chat_start_entity.dart';
import 'package:mentra/features/chat/domain/repo/chat_repo.dart';

class ChatRepoImpl implements ChatRepo {
  final ChatDataSource _chatDataSource;

  ChatRepoImpl(this._chatDataSource);

  @override
  Future<Either<Failure, ChatStartResponseEntity>> startChat(
    ChatStartRequestEntity entity,
  ) async {
    final model = ChatStartRequestModel.fromEntity(entity);
    return handleRequest<ChatStartResponseEntity>(
      request: () async {
        final responseModel = await _chatDataSource.startChat(model);
        return responseModel.toEntity();
      },
    );
  }

  @override
  Future<Either<Failure, ChatSendResponseEntity>> sendMessage(
    ChatSendRequestEntity entity,
  ) async {
    final model = ChatSendRequestModel.fromEntity(entity);
    return handleRequest<ChatSendResponseEntity>(
      request: () async {
        final responseModel = await _chatDataSource.sendMessage(model);
        return responseModel.toEntity();
      },
    );
  }
}
