import 'package:flutter/material.dart';
import 'package:riders_app/consts.dart';
import 'package:riders_app/widgets/buttons.dart';
import 'package:flutter/services.dart';
import 'package:riders_app/widgets/inputs.dart';

class ForgetPwScreen extends StatefulWidget {
  static const route = "/forgetPw";

  @override
  State<ForgetPwScreen> createState() => _ForgetPwScreenState();
}

class _ForgetPwScreenState extends State<ForgetPwScreen> {
  final TextEditingController _emailController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void _recoverPassword() {
    setState(() {
      _isLoading = true;
    });

    // Mock sending recovery link
    Future.delayed(const Duration(seconds: 2), () {
      setState(() {
        _isLoading = false;
      });

      // Show confirmation message
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Recovery link sent to your email'),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: kPrimaryColor,
        leading: const BackButton(
          color: Colors.white,
        ),
        title: const Text(
          "Forget Password",
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Lock Icon
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Icon(
                  Icons.lock_outline,
                  color: kPrimaryColor,
                  size: 100,
                ),
              ),
              const SizedBox(height: 20),

              // Instruction Text
              const Text(
                "Enter your email address to recover your password.",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 20),

              KudumTextField(
                placeholder: "Enter your email address",
                controller: _emailController,
                enabled: true,
                prefixIcon: const Icon(Icons.email),
              ),
              const SizedBox(height: 30),

              _isLoading
                  ? const CircularProgressIndicator()
                  : KudumButton(
                      text: "Recover Password",
                      type: ButtonType.primary,
                      onPressed: _recoverPassword,
                    ),

              const SizedBox(height: 20),

              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text(
                  "Back to Login",
                  style: TextStyle(color: kPrimaryColor),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
