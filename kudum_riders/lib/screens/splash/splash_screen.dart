import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:riders_app/consts.dart';
import 'package:riders_app/providers/base_providers.dart';
import 'package:riders_app/screens/home/home_screen.dart';
import 'package:riders_app/screens/login/login_ui_screen.dart';
import 'package:riders_app/screens/on_boarding/on_boarding_screen.dart';
import 'package:riders_app/utils/extensions.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashScreen extends ConsumerStatefulWidget {
  static const route = "/";

  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );

    _animation = Tween<double>(begin: 1, end: 10).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    // check if its the first time opening the app, if yes
    // show an on boarding segment
    SharedPreferences.getInstance().then((prefs) async {
      if (prefs.getBool("isFirstTime") ?? true) {
        await Future.delayed(const Duration(
          seconds: 2,
        ));
        if (mounted) {
          _controller.forward().then((_) {
            context.pushReplacement(OnBoardingScreen.route);
          });
        }
      } else {
        _validateTokens().then(_validateTokenCallback);
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _validateTokenCallback(bool success) async {
    await Future.delayed(const Duration(
      seconds: 2,
    ));
    if (success) {
      if (mounted) {
        context.pushReplacement(HomeScreen.route);
      }
    } else {
      if (mounted) {
        context.pushReplacement(LoginUiScreen.route);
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
        child: AnimatedBuilder(
          animation: _animation,
          builder: (context, child) {
            return Transform.scale(
              scale: _animation.value,
              child: Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: _animation.value > 1.4 ? kPrimaryColor : null,
                ),
                child: _animation.value > 1.4 ? Container() : Image.asset(kAssetAppLogoGif),
              ),
            );
          },
        ),
      ),
    );
  }
}
