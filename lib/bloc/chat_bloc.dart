import 'package:flutter_bloc/flutter_bloc.dart';
import '../model/message.dart';
import '../repositories/chat_repository.dart';
import 'chat_event.dart';
import 'chat_state.dart';

class ChatBloc extends Bloc<ChatEvent, ChatState> {
  final ChatRepository repo;

  ChatBloc(this.repo) : super(ChatInitial()) {
    on<LoadMessages>(_load);
    on<SendMessageEvent>(_send);
  }

  Future<void> _load(LoadMessages event, Emitter<ChatState> emit) async {
    emit(ChatLoading());
    final msgs = await repo.loadMessages();
    msgs.sort((a, b) => a.timestamp.compareTo(b.timestamp));
    emit(ChatLoaded(msgs));
  }

  Future<void> _send(SendMessageEvent event, Emitter<ChatState> emit) async {
    final state = this.state;
    if (state is! ChatLoaded) return;

    final msg = Message(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      text: event.text,
      timestamp: DateTime.now(),
      isMe: true,
    );

    final updated = [...state.messages, msg];
    emit(ChatLoaded(updated));

    await repo.saveMessages(updated);
  }
}
