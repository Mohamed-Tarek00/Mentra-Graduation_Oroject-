part of 'chat_cubit.dart';

abstract class ChatState  extends Equatable {
  @override
  List<Object> get props => [];
}

class ChatInitial extends ChatState {}

class ChatLoading extends ChatState {}

class ChatError extends ChatState {
  final String message; 
  ChatError(this.message);
   @override
  List<Object> get props => [message];
}

class ChatMessagesUpdated extends ChatState {
  final List<ChatMessage> messages;
  final bool isTyping; 
  ChatMessagesUpdated({required this.messages, this.isTyping = false});
   @override
  List<Object> get props => [messages,isTyping];
}
