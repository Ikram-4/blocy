import 'package:equatable/equatable.dart';

class Message extends Equatable {
  final String id;
  final String text;
  final DateTime timestamp;
  final bool isMe;

  const Message({
    required this.id,
    required this.text,
    required this.timestamp,
    required this.isMe,
  });

  @override
  List<Object?> get props => [id, text, timestamp, isMe];

  factory Message.fromJson(Map<String, dynamic> j) => Message(
        id: j['id'],
        text: j['text'],
        timestamp: DateTime.parse(j['timestamp']),
        isMe: j['isMe'],
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'text': text,
        'timestamp': timestamp.toIso8601String(),
        'isMe': isMe,
      };
}
