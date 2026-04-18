import 'dart:async';
import 'package:riders_app/api/chat_api.dart';
import 'package:riders_app/api/config/dio.dart';
import 'package:riders_app/consts.dart';
import 'package:riders_app/models/chat_model.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;

class WsChatApi implements ChatApi {
  late IO.Socket socket = IO.io(kMainApiBaseUrl, <String, dynamic>{
    'transports': ['websocket'],
    'autoConnect': false,
  });
  final String channel;
  final StreamController<ChatModel> _streamController = StreamController<ChatModel>.broadcast();

  WsChatApi(this.channel);

  @override
  Stream<ChatModel> getChats() {
    if (!socket.connected) {
      socket.connect();
    }

    // Listen for WebSocket messages
    socket.on(channel, (message) {
      print(message);
      _streamController.add(ChatModel.fromJson(message["data"]));
    });

    return _streamController.stream;
  }

  @override
  Future<bool> subscribe(String channel) async {
    if (!socket.connected) {
      socket.connect();
    }

    return true;
  }

  @override
  Future<bool> unsubscribe(String channel) async {
    socket.off(channel); // Stop listening to messages from the channel
    return true;
  }

  @override
  Future<List<ChatModel>> getInitialChats(int driverId) async {
    try {
      final response = await dio.get('/chat/driver/$driverId/customer');

      if (response.statusCode == 200) {
        List<ChatModel> chats = (response.data as List).map((chatData) => ChatModel.fromJson(chatData)).toList();

        return chats;
      } else {
        throw Exception('Failed to load chats');
      }
    } catch (e) {
      print('Error: $e');
      return [];
    }
  }

  void dispose() {
    _streamController.close();
    if (socket.connected) {
      socket.disconnect();
    }
  }

  @override
  Future<void> sendMessage(String message, int from, int to) async {
    socket.emit("*", {
      "channel": channel,
      "message": message,
      "from": from,
      "to": to,
      "fromDriver": false,
    });
  }
}
