import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kudum_driver/consts.dart';
import 'package:kudum_driver/utils/router.dart';

class RiderApp extends ConsumerWidget {
  const RiderApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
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
