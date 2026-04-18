import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:riders_app/app.dart';
import 'package:riders_app/common/payment_process.dart';
import 'package:riders_app/fragments/home/bookings_tab.dart';
import 'package:riders_app/fragments/home/service_category_grid.dart';
import 'package:riders_app/providers/current_ride_req_provider.dart';
import 'package:riders_app/screens/current_ride/current_ride_screen.dart';
import 'package:riders_app/screens/home/home_screen.dart';
import 'package:riders_app/utils/extensions.dart';

import '../firebase_options.dart';

GlobalKey<NavigatorState> rootNavigatorKey = GlobalKey();

final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
    FlutterLocalNotificationsPlugin();

Future<void> setupFirebase() async {
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  await flutterLocalNotificationsPlugin.initialize(
    const InitializationSettings(
        android: AndroidInitializationSettings(
          "@mipmap/ic_launcher",
        ),
        iOS: DarwinInitializationSettings()),
  );
  listenToFirebase();
}

void listenToFirebaseInternal(WidgetRef ref) {
  FirebaseMessaging.onMessage.listen((RemoteMessage data) {
    if (data.from!.contains("_general")) {
      processFirebaseNotification(data);
    } else {
      processFirebaseNotification(data);
      processForegroundNotification(data, ref);
    }
  });
}

void listenToFirebase() {
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
}

Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  // Handle background messages here
  processFirebaseNotification(message);
}

// This shows notification on topbar.
Future<void> processFirebaseNotification(RemoteMessage message) async {
  Map<String, dynamic> data = message.data;
  await showNotification(
    title: data["title"],
    body: data["status"],
    channelId: "com.example.riders_app",
    channelName: "Kudum Rider Notifications",
    channelDescription: "Notifications for rider notifications",
    color: Colors.blue,
    importance: Importance.high,
    priority: Priority.high,
    colorized: true,
  );
}

// This shows in app notifications.
Future<void> processForegroundNotification(
    RemoteMessage message, WidgetRef ref) async {
  print(message);
  var context = rootNavigatorKey.currentContext;
  if (message.data["status"] == "Rejected") {
    if (context != null) {
      context.showSnackBar(
          " Ride Rejected!\nDriver Remarks: ${message.data["cancellationReason"]}");
    }
  } else if (message.data["status"] == "Accepted") {
    // ref.invalidate(getUserCurrentRideInfoProvider);
    if (context != null) {
      context.showSnackBar("Ride Accepted");
      context.push(CurrentRideScreen.route,
          extra: int.parse(message.data["rideId"]));
    }
  } else if (message.data["status"] == "Completed") {
    // ref.invalidate(getUserCurrentRideInfoProvider);
    while (context!.canPop()) {
      context.pop();
    }
    context.push(HomeScreen.route);
    context.showSnackBar("Please pay now man");
  }
}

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
  AndroidNotificationDetails androidNotificationDetails =
      AndroidNotificationDetails(
    channelId,
    channelName,
    channelDescription: channelDescription,
    importance: importance,
    priority: priority,
    colorized: colorized,
    color: color,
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
