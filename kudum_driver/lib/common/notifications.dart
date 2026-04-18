import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:kudum_driver/providers/base_providers.dart';
import 'package:kudum_driver/screens/current_ride/current_ride_screen.dart';

import '../consts.dart';
import '../pigeons/location_service.dart';
import 'location_update_service.dart';

GlobalKey<NavigatorState> rootNavigatorKey = GlobalKey();

Future<void> showNotification({
  required String title,
  required String body,
  required String channelId,
  required String channelName,
  required String channelDescription,
  Color color = Colors.red,
  Importance importance = Importance.max,
  Priority priority = Priority.high,
  bool colorized = true,
}) async {
  // Make a channel
  AndroidNotificationDetails androidNotificationDetails = AndroidNotificationDetails(
    channelId,
    channelName,
    channelDescription: channelDescription,
    importance: importance,
    priority: priority,
    colorized: colorized,
    color: color,
    enableVibration: true,
    enableLights: true,
    playSound: true,
    sound: const RawResourceAndroidNotificationSound("sound"),
  );
  NotificationDetails notificationDetails = NotificationDetails(
    android: androidNotificationDetails,
    iOS: const DarwinNotificationDetails(),
  );

  // Show the notification
  await flutterLocalNotificationsPlugin.show(
    0,
    title,
    body,
    notificationDetails,
  );
}

Future<void> setupFirebaseMessaging() async {
  FirebaseMessaging.onMessage.listen((RemoteMessage data) {
    if (data.from!.contains("_general") || data.from!.contains("_chat")) {
      processFirebaseNotification(data);
    } else {
      processFirebaseNotification(data);
      processForegroundNotification(data);
    }
  });

  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
}

Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  processFirebaseNotification(message);
}

Future<void> processFirebaseNotification(RemoteMessage message) async {
  Map<String, dynamic> data = message.data;

  if (message.from!.contains("_ride")) {
    // All the ride related queries sent here
    final context = rootNavigatorKey.currentContext;
    if (data["status"] == "Accepted") {
      FirebaseMessaging.instance
          .subscribeToTopic("${message.data["rideId"]}_chat_driver");
      context?.push(CurrentRideScreen.route, extra: int.parse(data["rideId"]));
    } else if (data["status"] == "Completed") {
      // give back to profile location updater
      SEND_LOCATION_TO_RIDE = false;
    }
  } else {
    // The ride request sent and accepted/rejected
    await FirebaseMessaging.instance.subscribeToTopic("${message.data["rideId"]}_ride");

    await showNotification(
      title: data["title"],
      body: data["body"] ?? data["status"],
      channelId: "com.kudum.driver",
      channelName: "Driver Notification",
      channelDescription: "Notifications for driver notifications",
      color: Colors.blue,
      importance: Importance.high,
      priority: Priority.high,
      colorized: true,
    );
  }
}

Future<void> processForegroundNotification(RemoteMessage message) async {
  final context = rootNavigatorKey.currentContext;

  // Show a modal for the ride request
  if (context != null) {
    if ((message.data["type"] ?? "") == "RIDE_REQUEST") {
      _showRideRequestModal(context, message);
    }
  }
}

void _showRideRequestModal(BuildContext context, RemoteMessage message) {
  bool isLoading = false; // Loading state

  final int rideId = int.parse(message.data["rideId"] ?? "0");
  final String userName = message.data["customerName"] ?? "";
  final String userProfilePic = message.data["customerProfile"] ?? "";
  final String rideDetails = "Price: ${message.data["price"] ?? ""}";

  showModalBottomSheet(
    context: context,
    isScrollControlled: false,
    isDismissible: false,
    enableDrag: false,
    builder: (BuildContext context) {
      return StatefulBuilder(builder: (context, setState) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'New Ride Request!',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundImage: NetworkImage(userProfilePic),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Rider: $userName',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          rideDetails,
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              if (isLoading) ...[
                const CircularProgressIndicator(),
                const SizedBox(height: 20),
              ] else ...[
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton.icon(
                      onPressed: () {
                        setState(() => isLoading = true);
                        var api = ProviderScope.containerOf(context).read(rideApiProvider);
                        api.updateRideStatus(rideId, RideStatus.Accepted).then((_) async {
                          setState(() => isLoading = false);
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text("Accepted")),
                            );
                            if (context.mounted) {
                              Navigator.of(context).pop();
                            }
                            SEND_LOCATION_TO_RIDE = true;
                            SEND_LOCATION_TO_RIDE_ID = rideId;
                          }
                        });
                      },
                      icon: const Icon(Icons.check, color: Colors.white),
                      label: const Text(
                        'Accept',
                        style: TextStyle(
                          color: Colors.white,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                      ),
                    ),
                    ElevatedButton.icon(
                      onPressed: () {
                        setState(() => isLoading = true);
                        _rejectRide(rideId).then((_) {
                          setState(() => isLoading = false);
                        });
                      },
                      icon: const Icon(Icons.close, color: Colors.white),
                      label: const Text(
                        'Reject',
                        style: TextStyle(
                          color: Colors.white,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        );
      });
    },
  );
}

Future<void> _rejectRide(int rideId) async {
  final context = rootNavigatorKey.currentContext;

  await showDialog(
    context: context!,
    builder: (BuildContext context) {
      String? rejectionReason;

      return AlertDialog(
        title: const Text("Reject Ride Request"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text("Please provide a reason for rejecting the ride request:"),
            const SizedBox(height: 10),
            TextField(
              onChanged: (value) {
                rejectionReason = value;
              },
              decoration: const InputDecoration(
                labelText: "Reason",
                border: OutlineInputBorder(),
              ),
              maxLines: 3,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () {
              if (rejectionReason != null && rejectionReason!.isNotEmpty) {
                var api = ProviderScope.containerOf(context).read(rideApiProvider);
                api.updateRideStatus(rideId, RideStatus.Rejected, cancellationReason: rejectionReason!).then((_) {
                  if (context.mounted) {
                    Navigator.of(context).pop();
                    Navigator.of(context).pop();
                  }
                });
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Please provide a reason for rejection")),
                );
              }
            },
            child: const Text("Confirm"),
          ),
        ],
      );
    },
  );
}
