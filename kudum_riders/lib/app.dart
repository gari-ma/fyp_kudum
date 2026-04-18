import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riders_app/common/notifications.dart';
import 'package:riders_app/consts.dart';
import 'package:riders_app/main.dart';
import 'package:riders_app/utils/router.dart';
import 'package:riders_app/utils/websocket/message_ws.dart';

class RiderApp extends ConsumerStatefulWidget {
  const RiderApp({super.key});

  @override
  ConsumerState<RiderApp> createState() => _RiderAppState();
}

class _RiderAppState extends ConsumerState<RiderApp> {
  @override
  void initState() {
    listenToFirebaseInternal(ref);
    messageWs = MessageWs();
    messageWs.connect().then(print);

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    // we will add the ability of language choosing, theme modes here
    // so currently it is extends [ConsumerWidget]
    return ProviderScope(
      child: MaterialApp.router(
        routerConfig: fRoutes,
        theme: kAppLightTheme,
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
