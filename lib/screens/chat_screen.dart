import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/chat_bloc.dart';
import '../bloc/chat_event.dart';
import '../bloc/chat_state.dart';
import '../model/message.dart';
import '../repositories/chat_repository.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final controller = TextEditingController();
  final scroll = ScrollController();

  void send() {
    final text = controller.text.trim();
    if (text.isEmpty) return;

    context.read<ChatBloc>().add(SendMessageEvent(text));
    controller.clear();
    Future.delayed(const Duration(milliseconds: 100), scrollBottom);
  }

  void scrollBottom() {
    if (!scroll.hasClients) return;
    scroll.jumpTo(scroll.position.maxScrollExtent);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Local Chat App (BLoC)")),
      body: Column(
        children: [
          Expanded(
            child: BlocBuilder<ChatBloc, ChatState>(
              builder: (_, state) {
                if (state is ChatLoading) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (state is ChatLoaded) {
                  return ListView.builder(
                    controller: scroll,
                    itemCount: state.messages.length,
                    itemBuilder: (_, i) => chatBubble(state.messages[i]),
                  );
                }
                return const SizedBox();
              },
            ),
          ),
          inputBar(),
        ],
      ),
    );
  }

  Widget inputBar() {
    return Container(
      padding: const EdgeInsets.all(8),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: controller,
              decoration: const InputDecoration(hintText: "Type a message..."),
              onSubmitted: (_) => send(),
            ),
          ),
          IconButton(icon: const Icon(Icons.send), onPressed: send),
        ],
      ),
    );
  }

  Widget chatBubble(Message msg) {
    final align = msg.isMe ? Alignment.centerRight : Alignment.centerLeft;
    final color = msg.isMe ? Colors.blue : Colors.grey.shade300;
    final textColor = msg.isMe ? Colors.white : Colors.black87;

    return Align(
      alignment: align,
      child: Container(
        padding: const EdgeInsets.all(12),
        margin: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(msg.text, style: TextStyle(color: textColor)),
      ),
    );
  }
}
