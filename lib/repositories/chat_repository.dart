import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../model/message.dart';

class ChatRepository {
  static const key = 'local_chat_messages';
  late SharedPreferences prefs;

  Future<void> init() async {
    prefs = await SharedPreferences.getInstance();
  }

  Future<List<Message>> loadMessages() async {
    final raw = prefs.getString(key);
    if (raw == null) return [];
    final List list = jsonDecode(raw);
    return list.map((e) => Message.fromJson(e)).toList();
  }

  Future<void> saveMessages(List<Message> messages) async {
    await prefs.setString(
      key,
      jsonEncode(messages.map((m) => m.toJson()).toList()),
    );
  }
}
