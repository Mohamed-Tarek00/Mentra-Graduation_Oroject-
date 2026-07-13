import 'package:equatable/equatable.dart';

class ChatSendRequestEntity extends Equatable {
  final int sessionId;
  final String message;

  const ChatSendRequestEntity({required this.sessionId, required this.message});

  @override
  List<Object> get props => [sessionId, message];
}

class ChatSendResponseEntity extends Equatable {
  final String response;

  const ChatSendResponseEntity({
    required this.response,
  });

  @override
  List<Object> get props => [response];
}