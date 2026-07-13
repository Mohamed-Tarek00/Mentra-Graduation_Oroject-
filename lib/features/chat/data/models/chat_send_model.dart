import 'package:mentra/features/chat/domain/entities/chat_send_entity.dart';

class ChatSendRequestModel {
  final int sessionId;
  final String message;
  ChatSendRequestModel({required this.sessionId, required this.message});

  factory ChatSendRequestModel.fromEntity(ChatSendRequestEntity entity) {
    return ChatSendRequestModel(
      sessionId: entity.sessionId,
      message: entity.message,
    );
  }

  Map<String, dynamic> toJson() {
    return {'sessionId': sessionId, 'message': message};
  }
}

// data/models/chat_send_response_model.dart
class ChatSendResponseModel {
  final String response;
  ChatSendResponseModel({required this.response});

  factory ChatSendResponseModel.fromJson(Map<String, dynamic> json) {
    return ChatSendResponseModel(response: json['response']);
  }

  ChatSendResponseEntity toEntity() {
    return ChatSendResponseEntity(response: response);
  }
}
