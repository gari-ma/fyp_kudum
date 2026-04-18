import 'package:riders_app/models/chat_thread_model.dart';
import 'package:riders_app/providers/base_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'chat_provider.g.dart';

@riverpod
Future<ChatThread> getChatThread(GetChatThreadRef ref, int rideId) async {
  return await ref.watch(chatThreadApiProvider).getChatHistory(rideId);
}
