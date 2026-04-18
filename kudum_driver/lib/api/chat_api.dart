import 'package:kudum_driver/models/chat_model.dart';

abstract class ChatApi {
  Stream<ChatModel> getChats();
  Future<List<ChatModel>> getInitialChats(int riderId);
  Future<bool> subscribe(String channel);
  Future<bool> unsubscribe(String channel);
  Future<void> sendMessage(String message, int from, int to);
}
