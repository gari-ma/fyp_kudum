import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:kudum_driver/consts.dart';
import 'package:kudum_driver/providers/base_providers.dart';
import 'package:kudum_driver/screens/home/home_screen.dart';
import 'package:kudum_driver/screens/login/login_screen.dart';
import 'package:kudum_driver/utils/extensions.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashScreen extends ConsumerStatefulWidget {
  static const route = "/";

  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _validateTokens().then(_validateTokenCallback);
  }

  void _validateTokenCallback(bool success) {
    if (success) {
      if (mounted) {
        context.pushReplacement(HomeScreen.route);
      }
    } else {
      if (mounted) {
        context.pushReplacement(LoginScreen.route);
      }
    }
  }

  Future<bool> _validateTokens() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final authApi = ref.read(authApiProvider);

    String accessToken = prefs.getString("access_token") ?? "";
    String refreshToken = prefs.getString("refresh_token") ?? "";

    if (accessToken.isEmpty || refreshToken.isEmpty) {
      return false;
    }

    var x = await authApi.checkAccessToken(accessToken);
    if (x) {
      return true;
    }

    try {
      var newAccessToken = await authApi.revokeToken(refreshToken);
      await prefs.setString("access_token", newAccessToken ?? "");
      return true;
    } catch (e) {
      return false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SizedBox(
          width: 0.28 * context.width,
          child: Image.asset(kAssetAppLogoGif),
        ),
      ),
    );
  }
}
