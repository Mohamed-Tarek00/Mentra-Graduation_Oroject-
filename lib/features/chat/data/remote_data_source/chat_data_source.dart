import 'package:mentra/core/utils/api_service.dart';
import 'package:mentra/features/chat/data/models/chat_send_model.dart';
import 'package:mentra/features/chat/data/models/chat_start_model.dart';

abstract class ChatDataSource {
  Future<ChatStartResponseModel> startChat(ChatStartRequestModel request);
  Future<ChatSendResponseModel> sendMessage(ChatSendRequestModel request);
}

class ChatDataSourceImpl implements ChatDataSource {
  final ApiService _apiService;

  ChatDataSourceImpl(this._apiService);

  @override
  Future<ChatStartResponseModel> startChat(
    ChatStartRequestModel request,
  ) async {
    final data = request.toJson();
    final response = await _apiService.post(endPoint: 'Chat/start', data: data);
    return ChatStartResponseModel.fromJson(response);
  }

  @override
  Future<ChatSendResponseModel> sendMessage(
    ChatSendRequestModel request,
  ) async {
    final data = request.toJson();
    final response = await _apiService.post(endPoint: 'Chat/send', data: data);
    return ChatSendResponseModel.fromJson(response);
  }
}
