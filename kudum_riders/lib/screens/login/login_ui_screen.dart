import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:riders_app/api/config/exceptions.dart';
import 'package:riders_app/consts.dart';
import 'package:riders_app/providers/base_providers.dart';
import 'package:riders_app/screens/home/home_screen.dart';
import 'package:riders_app/screens/login/login_state.dart';
import 'package:riders_app/screens/signup/signup_screen.dart';
import 'package:riders_app/utils/devmode/devmode.dart';
import 'package:riders_app/utils/extensions.dart';
import 'package:riders_app/utils/painters.dart';
import 'package:riders_app/utils/services.dart';
import 'package:riders_app/widgets/buttons.dart';
import 'package:riders_app/widgets/inputs.dart';

class LoginUiScreen extends ConsumerStatefulWidget {
  static const route = "/login";

  const LoginUiScreen({super.key});

  @override
  ConsumerState<LoginUiScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginUiScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _handleLogin() async {
    startLoading(context);
    final authApi = ref.read(authApiProvider);
    final loginErrorNotifier = ref.read(loginErrorProvider.notifier);

    try {
      await authApi
          .logIn(
            _emailController.text,
            _passwordController.text,
          )
          .then(_logInCallback);
    } on ValidationException catch (e) {
      loginErrorNotifier.clearAllErrors();
      for (var message in e.messages) {
        if (message.toLowerCase().contains("password")) {
          loginErrorNotifier.addError("password", message);
        } else if (message.toLowerCase().contains("email")) {
          loginErrorNotifier.addError("email", message);
        }
      }

      _logInCallback(false);
    } catch (e) {
      _logInCallback(false);
    }
  }

  void _logInCallback(bool success) {
    if (success) {
      if (mounted) {
        context.showSnackBar("Log in successful");
        endLoading(context);
        context.pushReplacement(HomeScreen.route);
      }
    } else {
      if (mounted) {
        context.showSnackBar("Error Log In");
        endLoading(context);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return DevMode(
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        body: Column(
          children: [
            ClipPath(
              clipper: CurvyClipper(),
              child: Container(
                padding: const EdgeInsets.only(left: 8, right: 8, top: 8),
                color: kPrimaryColor,
                child: Column(
                  children: [
                    kVSpacer20,
                    kVSpacer20,
                    kVSpacer20,
                    kVSpacer20,
                    Image.asset(
                      kAssetAppLogoPng,
                      height: 100,
                      width: 100,
                    ),
                    kVSpacer10,
                    const Text(
                      'WELCOME',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const Text(
                      'Please Log in to continue',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.white,
                      ),
                    ),
                    kVSpacer20,
                    kVSpacer20,
                    KudumTextField(
                      isFromLogin: true,
                      enabled: true,
                      isObscure: false,
                      placeholder: 'hello@gmail.com',
                      controller: _emailController,
                      inputType: TextInputType.emailAddress,
                      prefixIcon: null,
                      label: const Text(
                        "EMAIL ADDRESS",
                        style: TextStyle(color: Colors.white),
                      ),
                      borderColor: Colors.white70,
                    ),
                    kVSpacer10,
                    KudumTextField(
                      isFromLogin: true,
                      enabled: true,
                      isObscure: true,
                      placeholder: 'Enter Your Password',
                      controller: _passwordController,
                      prefixIcon: null,
                      label: const Text(
                        "PASSWORD",
                        style: TextStyle(color: Colors.white),
                      ),
                      borderColor: Colors.white70,
                    ),
                    Container(
                      width: context.width,
                      margin: const EdgeInsets.only(bottom: 15),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 2),
                      child: const Text(
                        "Forget password?",
                        textAlign: TextAlign.end,
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    KudumButton(
                      text: "Log In",
                      type: ButtonType.secondary,
                      onPressed: _handleLogin,
                      needsPadding: true,
                    ),
                    kVSpacer20,
                    kVSpacer20,
                    kVSpacer20,
                    kVSpacer20,
                    kVSpacer20,
                  ],
                ),
              ),
            ),
            Expanded(
              child: Container(
                width: double.maxFinite,
                decoration: const BoxDecoration(color: Colors.white),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "Don’t have an account?",
                      style: TextStyle(fontSize: 18),
                    ),
                    GestureDetector(
                      onTap: () {
                        context.push(SignupScreen.route);
                      },
                      child: const Text(
                        'Sign up',
                        style: TextStyle(
                          color: kPrimaryColor,
                          fontSize: 18,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
