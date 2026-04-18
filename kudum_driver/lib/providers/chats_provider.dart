import 'package:kudum_driver/models/chat_model.dart';
import 'package:kudum_driver/models/chat_thread_model.dart';
import 'package:kudum_driver/providers/base_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'chats_provider.g.dart';

@riverpod
Future<ChatThread> getChatThread(GetChatThreadRef ref, int rideId) async {
  return await ref.watch(chatThreadApiProvider).getChatHistory(rideId);
}
