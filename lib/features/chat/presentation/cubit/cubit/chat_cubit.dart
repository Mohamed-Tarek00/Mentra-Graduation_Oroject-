import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:mentra/features/chat/data/models/chat_message.dart';
import 'package:mentra/features/chat/domain/entities/chat_send_entity.dart';
import 'package:mentra/features/chat/domain/entities/chat_start_entity.dart';
import 'package:mentra/features/chat/domain/usecase/send_message_usecase.dart';
import 'package:mentra/features/chat/domain/usecase/start_chat_usecase.dart';

part 'chat_state.dart';

class ChatCubit extends Cubit<ChatState> {
  final StartChatUsecase startChatUsecase;
  final SendMessageUsecase sendMessageUsecase;
  
  int? currentSessionId;
  List<ChatMessage> messages = [];

  ChatCubit(this.startChatUsecase, this.sendMessageUsecase) : super(ChatInitial());

  Future<void> startChat(int documentId) async {
    emit(ChatLoading());
    
    final request = ChatStartRequestEntity(documentId: documentId);
    final result = await startChatUsecase(request);
    
    result.fold(
      (failure) => emit(ChatError(failure.errorMessage)), 
      (response) {
        currentSessionId = response.sessionId;
        emit(ChatMessagesUpdated(messages: List.from(messages))); 
      },
    );
  }

  Future<void> sendMessage(String text) async {
    if (currentSessionId == null) return;
    
    messages.add(ChatMessage(text: text, isUser: true));
    emit(ChatMessagesUpdated(messages: List.from(messages), isTyping: true));

    final request = ChatSendRequestEntity(
      sessionId: currentSessionId!, 
      message: text,
    );
    
    final result = await sendMessageUsecase(request);
    
    result.fold(
      (failure) {
        emit(ChatError(failure.errorMessage));
        emit(ChatMessagesUpdated(messages: List.from(messages), isTyping: false));
      },
      (response) {
        messages.add(ChatMessage(text: response.response, isUser: false));
        emit(ChatMessagesUpdated(messages: List.from(messages), isTyping: false));
      },
    );
  }
}
