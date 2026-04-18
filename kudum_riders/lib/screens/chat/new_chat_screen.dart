import 'dart:async';
import 'dart:convert';

import 'package:after_layout/after_layout.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riders_app/consts.dart';
import 'package:riders_app/main.dart';
import 'package:riders_app/models/chat_model.dart';
import 'package:riders_app/models/chat_thread_model.dart';
import 'package:riders_app/providers/base_providers.dart';

List<ChatModel> CurrentChats = [];

class ChatScreen extends ConsumerStatefulWidget {
  static const route = "/chat";

  final int rideId;

  const ChatScreen({
    super.key,
    required this.rideId,
  });

  @override
  ConsumerState<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends ConsumerState<ChatScreen> with AfterLayoutMixin {
  ChatThread? chatThread;

  final ScrollController _scrollController = ScrollController();
  TextEditingController chatInputController = TextEditingController();
  int uid = 0;
  bool isLoading = true;

  @override
  void dispose() {
    _scrollController.dispose();
    chatInputController.dispose();
    messageWs.socket?.off(widget.rideId.toString(), _handleMessage);
    messageWs.socket?.off("${widget.rideId}_read_driver", _handleReadMessage);
    super.dispose();
  }

  void _sendMessage() {
    if (chatInputController.text.isEmpty) {
      return;
    }

    // send the message
    Map<String, dynamic> message = {
      "message": chatInputController.text,
      "status": "PENDING",
      "fromDriver": false,
    };

    // before received have to say sending
    CurrentChats.add(ChatModel(id: 2, message: chatInputController.text, sentAt: DateTime.now().toIso8601String(), delivered: false, fromDriver: false)..sending = true);

    setState(() {});

    updateScrollPosition();

    chatInputController.clear();

    ref.read(chatThreadApiProvider).sendMessage(jsonEncode(message), chatThread!.id, widget.rideId).then((id) {
      CurrentChats.last.sending = false;
      CurrentChats.last.id = id;
      setState(() {});

      updateScrollPosition();
    });
  }

  @override
  void initState() {
    messageWs.socket?.on(widget.rideId.toString(), _handleMessage);
    messageWs.socket?.on("${widget.rideId}_read_driver", _handleReadMessage);
    super.initState();
  }

  void _handleReadMessage(msg) {
    print(msg);
    final msgTemp = CurrentChats;
    // // WWe have to update the entry here to read
    for (var message in CurrentChats) {
      if (message.id.toString().trim() == msg["chatId"]) {
        message.delivered = true;
        setState(() {});
      }
    }
  }

  void _handleMessage(dynamic msg) {
    final data = msg;
    if (data["fromDriver"]) {
      // Add the new message to the chat
      CurrentChats.add(ChatModel(
        id: data["messageId"],
        message: data["message"] ?? "",
        sentAt: DateTime.now().toIso8601String(),
        delivered: true,
        fromDriver: true,
      ));

      // message Id should also come here
      ref.read(chatThreadApiProvider).sendSeenAck(data["messageId"], false, widget.rideId);

      setState(() {});

      updateScrollPosition();
    }
  }

  @override
  FutureOr<void> afterFirstLayout(BuildContext context) {
    // Should Initially load all the chats in this thread and populate it in the screen
    ref.read(chatThreadApiProvider).getChatHistory(widget.rideId).then((data) {
      chatThread = data;
      CurrentChats.clear();
      CurrentChats.addAll(data.chats);
      isLoading = false;

      setState(() {});

      SendSeenAck();

      updateScrollPosition();
    });
  }

  void updateScrollPosition() {
    if (CurrentChats.isNotEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((c) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent + 100,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      });
    }
  }

  void SendSeenAck() {
    for (var message in CurrentChats) {
      // Send Ack for all the other person chat only
      if (message.fromDriver == true && message.delivered != true) {
        ref.read(chatThreadApiProvider).sendSeenAck(message.id, false, widget.rideId);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const BackButton(color: Colors.white),
        title: Text("Chats", style: kSubtitle.copyWith(color: Colors.white)),
        backgroundColor: kPrimaryColor,
      ),
      body: Column(
        children: [
          if (isLoading)
            const Expanded(
              child: Center(
                child: CircularProgressIndicator(),
              ),
            )
          else
            CurrentChats.isEmpty
                ? const Expanded(child: Center(child: Text("Empty conversation")))
                : Expanded(
                    child: ListView.builder(
                      controller: _scrollController,
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      itemCount: CurrentChats.length,
                      itemBuilder: (context, index) {
                        bool isMe = CurrentChats[index].fromDriver;
                        return Align(
                          alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
                          child: Row(
                            mainAxisAlignment: !isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Container(
                                margin: const EdgeInsets.symmetric(vertical: 4),
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: isMe ? kPrimaryColor : Colors.grey[300],
                                  borderRadius: BorderRadius.only(
                                    topLeft: const Radius.circular(16),
                                    topRight: const Radius.circular(16),
                                    bottomLeft: !isMe ? const Radius.circular(16) : Radius.zero,
                                    bottomRight: !isMe ? Radius.zero : const Radius.circular(16),
                                  ),
                                ),
                                child: Text(
                                  CurrentChats[index].message ?? "",
                                  style: TextStyle(
                                    color: isMe ? Colors.white : Colors.black,
                                  ),
                                ),
                              ),
                              if (!CurrentChats[index].fromDriver)
                                CurrentChats[index].sending
                                    ? Container(
                                        padding: const EdgeInsets.all(2),
                                        width: 10,
                                        height: 10,
                                        child: const CircularProgressIndicator(
                                          strokeWidth: 2,
                                        ),
                                      )
                                    : CurrentChats[index].delivered
                                        ? const Icon(
                                            Icons.check_circle,
                                            size: 10,
                                          )
                                        : const Icon(
                                            Icons.check_circle_outline,
                                            size: 10,
                                          )
                            ],
                          ),
                        );
                      },
                    ),
                  ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            color: Colors.white,
            height: 70,
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: chatInputController,
                    decoration: InputDecoration(
                      hintText: "Write a message...",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4),
                    color: kPrimaryColor,
                  ),
                  child: IconButton(
                    icon: const Icon(Icons.send, color: Colors.white, size: 36),
                    onPressed: _sendMessage,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
