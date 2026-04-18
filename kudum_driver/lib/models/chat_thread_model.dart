import 'package:kudum_driver/models/chat_model.dart';
import 'package:kudum_driver/models/ride_model.dart';

enum ChatStatus { open, closed }

class ChatThread {
  final int id;
  final String title;
  final ChatStatus chatStatus;
  final DateTime createdAt;
  final List<ChatModel> chats;

  ChatThread({
    required this.id,
    required this.title,
    this.chatStatus = ChatStatus.open,
    required this.createdAt,
    required this.chats,
  });

  // Factory constructor to create an instance from JSON
  factory ChatThread.fromJson(Map<String, dynamic> json) {
    return ChatThread(
      id: json['id'],
      title: json['title'],
      chatStatus: ChatStatus.values.firstWhere(
        (e) => e.toString().split('.').last == json['chatStatus'],
        orElse: () => ChatStatus.open,
      ),
      createdAt: DateTime.parse(json['created_at']),
      chats: (json['chats'] as List<dynamic>).map((chat) => ChatModel.fromJson(chat)).toList(),
    );
  }

  // Method to convert an instance to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'chatStatus': chatStatus.toString().split('.').last,
      'created_at': createdAt.toIso8601String(),
      'chats': chats.map((chat) => chat.toJson()).toList(),
    };
  }
}
