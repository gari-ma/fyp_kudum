import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:kudum_driver/api/config/auth_interceptor.dart';
import 'package:kudum_driver/api/config/dio.dart';
import 'package:kudum_driver/app.dart';
import 'package:kudum_driver/utils/websocket/message_ws.dart';
import 'package:permission_handler/permission_handler.dart';
import 'common/notifications.dart';
import 'consts.dart';
import 'firebase_options.dart';

late MessageWs messageWs;

Future<void> setup() async {
  GoogleFonts.config.allowRuntimeFetching = true;
  dio.interceptors.add(AuthInterceptor());

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  await flutterLocalNotificationsPlugin.initialize(
    const InitializationSettings(
      android: AndroidInitializationSettings(
        "@mipmap/ic_launcher",
      ),
      iOS: DarwinInitializationSettings(),
    ),
  );

  messageWs = MessageWs();
  messageWs.connect().then(print);

  setupFirebaseMessaging();

  // For Android 13+ permissions
  if (await Permission.notification.isDenied) {
    await Permission.notification.request();
  }
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setup();
  runApp(const RiderApp());
}
