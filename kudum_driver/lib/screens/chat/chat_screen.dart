// import 'dart:async';
//
// import 'package:after_layout/after_layout.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:kudum_driver/api/impl/ws_chat_api.dart';
// import 'package:kudum_driver/models/chat_model.dart';
// import 'package:kudum_driver/providers/base_providers.dart';
// import 'package:kudum_driver/providers/chats_provider.dart';
// import 'package:shared_preferences/shared_preferences.dart';
//
// import '../../consts.dart';
//
// class ChatScreen extends ConsumerStatefulWidget {
//   static const route = "/chat";
//   final int riderId;
//
//   const ChatScreen({super.key, required this.riderId});
//
//   @override
//   ConsumerState<ChatScreen> createState() => _ChatScreenState();
// }
//
// class _ChatScreenState extends ConsumerState<ChatScreen> with AfterLayoutMixin {
//   final List<ChatModel> _messages = [];
//   final TextEditingController _controller = TextEditingController();
//   final ScrollController scrollController = ScrollController();
//   String channel = "";
//   int uid = 0;
//   late StreamSubscription streamController;
//
//   @override
//   Future<void> afterFirstLayout(BuildContext context) async {
//     SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
//     uid = sharedPreferences.getInt("uid") ?? 0;
//
//     // // Bigger comes first
//     // channel = widget.riderId > uid
//     //     ? "${widget.riderId}_${uid}_channel"
//     //     : "${uid}_${widget.riderId}_channel";
//     //
//     // // Previous chats
//     // final chatApi = ref.read(chatApiProvider(channel));
//     // chatApi.getInitialChats(widget.riderId).then((chats) {
//     //   _messages.addAll(chats);
//     //   setState(() {});
//     //   scrollController.animateTo(scrollController.position.maxScrollExtent,
//     //       duration: const Duration(microseconds: 10), curve: Curves.easeOut);
//     // });
//     //
//     // streamController = ref.read(chatApiProvider(channel)).getChats().listen((data) {
//     //   // Add chat to the screen
//     //   _messages.add(data);
//     //   if(context.mounted) {
//     //     setState(() {});
//     //   }
//     //   scrollController.animateTo(scrollController.position.maxScrollExtent,
//     //       duration: const Duration(microseconds: 10), curve: Curves.easeOut);
//     // });
//   }
//
//   @override
//   void dispose() {
//     if(ref.read(chatApiProvider(channel)) is WsChatApi) {
//       (ref.read(chatApiProvider(channel)) as WsChatApi).dispose();
//     }
//     streamController.cancel();
//     super.dispose();
//   }
//
//   Future<void> _sendMessage() async {
//     if (_controller.text.isNotEmpty) {
//       final chatApi = ref.read(chatApiProvider(channel));
//       await chatApi.sendMessage(_controller.text, uid, widget.riderId);
//       setState(() {
//         _controller.clear();
//         scrollController.animateTo(
//           scrollController.position.maxScrollExtent,
//           duration: const Duration(microseconds: 10),
//           curve: Curves.easeOut,
//         );
//       });
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         leading: const BackButton(color: Colors.white),
//         title: Text("Chats", style: kSubtitle.copyWith(color: Colors.white)),
//         backgroundColor: kPrimaryColor,
//       ),
//       body: Column(
//         children: [
//           Expanded(
//             child: ListView.builder(
//               controller: scrollController,
//               padding: const EdgeInsets.symmetric(horizontal: 8),
//               itemCount: _messages.length,
//               itemBuilder: (context, index) {
//                 bool isMe = _messages[index].fromDriver;
//                 return Align(
//                   alignment:
//                       isMe ? Alignment.centerRight : Alignment.centerLeft,
//                   child: Container(
//                     margin: const EdgeInsets.symmetric(vertical: 4),
//                     padding: const EdgeInsets.all(12),
//                     decoration: BoxDecoration(
//                       color: isMe ? kPrimaryColor : Colors.grey[300],
//                       borderRadius: BorderRadius.only(
//                         topLeft: const Radius.circular(16),
//                         topRight: const Radius.circular(16),
//                         bottomLeft:
//                             isMe ? const Radius.circular(16) : Radius.zero,
//                         bottomRight:
//                             isMe ? Radius.zero : const Radius.circular(16),
//                       ),
//                     ),
//                     child: Text(
//                       _messages[index].message,
//                       style: TextStyle(
//                         color: isMe ? Colors.white : Colors.black,
//                       ),
//                     ),
//                   ),
//                 );
//               },
//             ),
//           ),
//           Positioned(
//             bottom: 4,
//             left: 0,
//             right: 0,
//             child: Container(
//               padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
//               color: Colors.white,
//               height: 70,
//               child: Row(
//                 children: [
//                   Expanded(
//                     child: TextField(
//                       controller: _controller,
//                       decoration: InputDecoration(
//                         hintText: "Write a message...",
//                         border: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(8),
//                         ),
//                       ),
//                     ),
//                   ),
//                   const SizedBox(width: 10),
//                   Container(
//                     decoration: BoxDecoration(
//                       borderRadius: BorderRadius.circular(4),
//                       color: kPrimaryColor,
//                     ),
//                     child: IconButton(
//                       icon: Icon(Icons.send, color: Colors.white, size: 36),
//                       onPressed: _sendMessage,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
