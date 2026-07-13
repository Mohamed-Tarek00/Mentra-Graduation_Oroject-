import 'package:mentra/features/chat/domain/entities/chat_start_entity.dart';

class ChatStartRequestModel {
  final int documentId;
  ChatStartRequestModel({required this.documentId});

  factory ChatStartRequestModel.fromEntity(ChatStartRequestEntity entity) {
    return ChatStartRequestModel(documentId: entity.documentId);
  }

  Map<String, dynamic> toJson() {
    return {'documentId': documentId};
  }
}

class ChatStartResponseModel {
  final int sessionId;
  ChatStartResponseModel({required this.sessionId});

  factory ChatStartResponseModel.fromJson(Map<String, dynamic> json) {
    return ChatStartResponseModel(sessionId: json['sessionId']);
  }

  ChatStartResponseEntity toEntity() {
    return ChatStartResponseEntity(sessionId: sessionId);
  }
}

