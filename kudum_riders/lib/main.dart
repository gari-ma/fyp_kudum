import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riders_app/api/config/auth_interceptor.dart';
import 'package:riders_app/api/config/dio.dart';
import 'package:riders_app/app.dart';
import 'package:riders_app/utils/websocket/message_ws.dart';

import 'common/notifications.dart';

late MessageWs messageWs;

void setup() {
  GoogleFonts.config.allowRuntimeFetching = true;
  dio.interceptors.add(AuthInterceptor());
}

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  setup();
  setupFirebase();
  runApp(const RiderApp());
}
