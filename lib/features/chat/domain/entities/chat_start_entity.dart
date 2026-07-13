import 'package:equatable/equatable.dart';

class ChatStartRequestEntity extends Equatable {
  final int documentId;

  const ChatStartRequestEntity({required this.documentId});

  @override
  List<Object> get props => [documentId];
}

class ChatStartResponseEntity extends Equatable {
  final int sessionId;

  const ChatStartResponseEntity({
    required this.sessionId,
  });

  @override
  List<Object> get props => [sessionId];
}