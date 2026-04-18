import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:kudum_driver/api/config/exceptions.dart';
import 'package:kudum_driver/consts.dart';
import 'package:kudum_driver/providers/base_providers.dart';
import 'package:kudum_driver/screens/home/home_screen.dart';
import 'package:kudum_driver/screens/login/login_state.dart';
import 'package:kudum_driver/screens/signup/register_begin_screen.dart';
import 'package:kudum_driver/utils/devmode/dev_mode.dart';
import 'package:kudum_driver/utils/extensions.dart';
import 'package:kudum_driver/widgets/buttons.dart';
import 'package:kudum_driver/widgets/inputs.dart';

class LoginScreen extends ConsumerStatefulWidget {
  static const route = "/login";

  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _handleLogin() async {
    showDialog(
        context: context,
        barrierDismissible: false,
        builder: (c) => const Center(
              child: CircularProgressIndicator(
                color: Colors.white,
              ),
            ));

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
        context.pop();
        context.pushReplacement(HomeScreen.route);
      }
    } else {
      if (mounted) {
        context.showSnackBar("Error Log In");
        context.pop();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return DevMode(
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        body: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                backgroundColor: kPrimaryColor,
                radius: 0.13 * context.width,
                child: Image.asset(
                  kAssetAppLogoGif,
                ),
              ),
              kVSpacer20,
              Column(
                children: [
                  KudumTextField(
                    enabled: true,
                    isObscure: false,
                    placeholder: 'Enter Your Email',
                    controller: _emailController,
                    inputType: TextInputType.emailAddress,
                    prefixIcon: const Icon(
                      Icons.email,
                    ),
                  ),
                  KudumTextField(
                    enabled: true,
                    isObscure: true,
                    placeholder: 'Enter Your Password',
                    controller: _passwordController,
                    prefixIcon: const Icon(
                      Icons.lock,
                    ),
                  ),
                  Container(
                    width: context.width,
                    margin: const EdgeInsets.only(bottom: 15),
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
                    child: const Text(
                      "Forget password?",
                      textAlign: TextAlign.end,
                      style: TextStyle(
                        color: Colors.grey,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  KudumButton(
                    text: "Log In",
                    type: ButtonType.primary,
                    onPressed: _handleLogin,
                  ),
                ],
              ),
              const SizedBox(
                height: 15,
              ),
              SizedBox(
                width: context.width,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "Haven't registered yet ?  ",
                      style: TextStyle(),
                    ),
                    GestureDetector(
                      onTap: () {
                        context.push(RegisterBeginScreen.route);
                      },
                      child: const Text(
                        "Register now",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: kPrimaryColor,
                        ),
                      ),
                    )
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
