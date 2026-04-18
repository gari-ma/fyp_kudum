import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:riders_app/consts.dart';
import 'package:riders_app/models/sign_up_request.dart';
import 'package:riders_app/providers/base_providers.dart';
import 'package:riders_app/screens/login/login_ui_screen.dart';
import 'package:riders_app/screens/signup/signup_state.dart';
import 'package:riders_app/screens/signup/widgets/countrycode_dropdown.dart';
import 'package:riders_app/utils/extensions.dart';
import 'package:riders_app/utils/painters.dart';
import 'package:riders_app/widgets/buttons.dart';
import 'package:riders_app/widgets/inputs.dart';

import '../../api/config/exceptions.dart';

class SignupScreen extends ConsumerStatefulWidget {
  static const route = "/signup";

  const SignupScreen({super.key});

  @override
  ConsumerState<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends ConsumerState<SignupScreen> {
  late final CountryCodeDropdown dropdownWidget;

  List<String> dobList = [];
  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _phoneNumberController = TextEditingController();
  final TextEditingController _dobController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  _SignupScreenState() {
    dropdownWidget = CountryCodeDropdown(
      phoneController: _phoneNumberController,
    );
  }
  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    _fullNameController.dispose();
    _phoneNumberController.dispose();
    _dobController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  Future<void> _signUp() async {
    final authApi = ref.read(authApiProvider);
    final signUpErrorNotifier = ref.read(signUpErrorProvider.notifier);
    signUpErrorNotifier.clearAllErrors();

    try {
      await authApi
          .signUp(
            SignUpRequestModel(
              fullName: _fullNameController.text,
              address: _addressController.text,
              phone: dropdownWidget.getValue + _phoneNumberController.text,
              email: _emailController.text,
              password: _passwordController.text,
              ppPhoto: "",
              dob: _dobController.text,
            ),
          )
          .then(_signUpCallback);
    } on ValidationException catch (e) {
      signUpErrorNotifier.clearAllErrors();
      for (var message in e.messages) {
        if (message.toLowerCase().contains("fullname")) {
          signUpErrorNotifier.addError("full_name", message);
        } else if (message.toLowerCase().contains("password")) {
          signUpErrorNotifier.addError("password", message);
        } else if (message.toLowerCase().contains("email")) {
          signUpErrorNotifier.addError("email", message);
        } else if (message.toLowerCase().contains("phone")) {
          signUpErrorNotifier.addError("phone", message);
        } else if (message.toLowerCase().contains("address")) {
          signUpErrorNotifier.addError("address", message);
        } else if (message.toLowerCase().contains("dob")) {
          signUpErrorNotifier.addError("dob", message);
        }
      }

      _signUpCallback(false);
    } catch (e) {
      _signUpCallback(false);
    }
  }

  void _signUpCallback(bool success) {
    if (success) {
      if (mounted) {
        context.showSnackBar("Sign up successful");
        context.pushReplacement(LoginUiScreen.route);
      }
    } else {
      if (mounted) {
        context.showSnackBar("Error Sign Up");
      }
    }
  }

  void _showDatePicker() async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    print('Picked Date: $pickedDate'); // Debug statement
    if (pickedDate != null) {
      String isoDate = pickedDate.toIso8601String();
      _dobController.text = isoDate.substring(0, 10);
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    final errorMessages = ref.watch(signUpErrorProvider);
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              ClipPath(
                clipper: CurvyClipper(),
                child: Container(
                  color: kPrimaryColor,
                  width: double.maxFinite,
                  child: Column(
                    children: [
                      kVSpacer8,
                      Hero(
                        tag: "logo",
                        child: Image.asset(
                          kAssetAppLogoPng,
                          width: 0.3 * context.width,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Column(
                children: [
                  KudumTextField(
                    enabled: true,
                    inputType: TextInputType.name,
                    placeholder: 'Enter Your Full Name',
                    controller: _fullNameController,
                    errorText: errorMessages["full_name"]?.first,
                    prefixIcon: Icon(Icons.person),
                  ),
                  KudumTextField(
                    enabled: true,
                    inputType: TextInputType.phone,
                    placeholder: 'Enter Your Phone Number',
                    controller: _phoneNumberController,
                    errorText: errorMessages["phone"]?.first,
                    prefixIcon: dropdownWidget,
                  ),
                  KudumTextField(
                    enabled: true,
                    inputType: TextInputType.text,
                    placeholder: 'Enter Your Address',
                    controller: _addressController,
                    errorText: errorMessages["address"]?.first,
                    prefixIcon: Icon(
                      Icons.location_on,
                    ),
                  ),
                  KudumTextField(
                    enabled: true,
                    inputType: TextInputType.emailAddress,
                    placeholder: 'Enter Your Email Address',
                    controller: _emailController,
                    errorText: errorMessages["email"]?.first,
                    prefixIcon: Icon(
                      Icons.email,
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      KudumTextField(
                        enabled: true,
                        inputType: TextInputType.visiblePassword,
                        placeholder: 'Enter Your Password',
                        controller: _passwordController,
                        isObscure: true,
                        errorText: errorMessages["password"]?.first,
                        prefixIcon: Icon(
                          Icons.lock,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [

                            Text(
                              "• At least 8 characters",
                              style: TextStyle(color: kPrimaryColor),
                            ),
                            Text(
                              "• At least one uppercase letter and one number ",
                              style: TextStyle(color:kPrimaryColor),
                            ),

                            Text(
                              "• At least one special character (!@#\$%^&*)",
                              style: TextStyle(color: kPrimaryColor),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  GestureDetector(
                    onTap: _showDatePicker,
                    child: KudumTextField(
                      inputType: TextInputType.datetime,
                      placeholder: 'Choose Your Date of Birth',
                      controller: _dobController,
                      errorText: errorMessages["dob"]?.first,
                      enabled: false,
                      prefixIcon: Icon(
                        Icons.calendar_today,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: KudumButton(
                      text: "Sign Up",
                      type: ButtonType.primary,
                      onPressed: _signUp,
                    ),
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
                      "Already registered?  ",
                      style: TextStyle(),
                    ),
                    GestureDetector(
                      onTap: () {
                        context.pop();
                      },
                      child: const Text(
                        "Log In",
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
