import 'dart:async';

import 'package:kudum_driver/consts.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;

class MessageWs {
  IO.Socket? socket;
  static final MessageWs _instance = MessageWs._internal();

  MessageWs._internal();

  factory MessageWs() {
    return _instance;
  }

  Future<bool> connect() async {
    try {
      socket = IO.io(kMainApiBaseUrl, <String, dynamic>{
        'transports': ['websocket'],
        'autoConnect': false,
      });
      socket?.connect();
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> disconnect() async {
    try {
      if (socket != null && socket!.connected) {
        socket!.disconnect();
        return true;
      }
      return false;
    } catch (e) {
      return false;
    }
  }

  Future<int> sendMessage(String message, String channel, String rideId) async {
    final completer = Completer<int>();

    socket?.emitWithAck("chats", {
      "channel": channel,
      "rideId": rideId,
      "message": message,
    }, ack: (response) {
      if (response['status'] == 'success') {
        completer.complete(response["messageId"]);
      } else {
        completer.complete(response["messageId"]);
      }
    });

    return completer.future;
  }

  void sendSeenAck(int chatId, bool fromDriver, int rideId) {
    // send seen ack
    socket?.emit("seen", {
      "channel": rideId.toString(),
      "chatId": chatId.toString(),
      "fromDriver": fromDriver,
    });
  }

  void sendDriverLocation(int rideId, double latitude, double longitude) {
    socket?.emit("ride-update", {
      "rideId": rideId,
      "latitude": latitude,
      "longitude": longitude
    });
  }
}
