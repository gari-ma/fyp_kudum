import 'package:kudum_driver/api/config/dio.dart';
import 'package:kudum_driver/main.dart';
import 'package:kudum_driver/models/chat_thread_model.dart';

abstract class ChatThreadApi {
  Future<ChatThread> getChatHistory(int rideId);
  Future<int> sendMessage(String message, int chatThreadId, int rideId);
  void sendSeenAck(int chatId, bool fromDriver, int rideId);
}

class RestChatThreadApi implements ChatThreadApi {
  @override
  Future<ChatThread> getChatHistory(int rideId) async {
    try {
      final response = await dio.get('/chat/$rideId');

      if (response.statusCode == 200) {
        ChatThread chats = ChatThread.fromJson(response.data);

        return chats;
      } else {
        throw Exception('Failed to load chats');
      }
    } catch (e) {
      throw Exception('Failed to load chats');
    }
  }

  @override
  Future<int> sendMessage(String message, int chatThreadId, int rideId) async {
    final res = await messageWs.sendMessage(message, chatThreadId.toString(), rideId.toString());
    return res;
  }

  @override
  void sendSeenAck(int chatId, bool fromDriver, int rideId) {
    //
    messageWs.sendSeenAck(chatId, fromDriver, rideId);
  }
}
