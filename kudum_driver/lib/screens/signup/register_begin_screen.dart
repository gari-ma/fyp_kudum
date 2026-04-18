import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:kudum_driver/consts.dart';
import 'package:kudum_driver/screens/signup/provider/form_data_provider.dart';
import 'package:kudum_driver/screens/signup/register_vehicle_screen.dart';
import 'package:kudum_driver/screens/signup/widgets/countrycode_dropdown.dart';
import 'package:kudum_driver/screens/signup/widgets/custom_text_input.dart';
import 'package:kudum_driver/utils/extensions.dart';
import 'package:kudum_driver/widgets/buttons.dart';
import 'package:kudum_driver/widgets/inputs.dart';

class RegisterBeginScreen extends ConsumerStatefulWidget {
  static const route = "/register";
  const RegisterBeginScreen({super.key});

  @override
  _RegisterBeginScreenState createState() => _RegisterBeginScreenState();
}

class _RegisterBeginScreenState extends ConsumerState<RegisterBeginScreen> {
  late final TextEditingController _fullnameController;
  late final TextEditingController _phoneNumberController = TextEditingController();
  late final TextEditingController _dobController;
  late final TextEditingController _emailController;
  late final TextEditingController _residentalAddressController;
  late final TextEditingController _yearOfExperienceController;
  late final TextEditingController _passwordController;
  late final CountryCodeDropdown dropdownWidget;

  _RegisterBeginScreenState() {
    dropdownWidget = CountryCodeDropdown(
      phoneController: _phoneNumberController,
    );
  }

  @override
  void initState() {
    super.initState();

    final formData = ref.read(registerFormDataProvider);

    _fullnameController = TextEditingController(text: formData.fullname);
    _dobController = TextEditingController(text: formData.dob);
    _emailController = TextEditingController(text: formData.email);
    _residentalAddressController = TextEditingController(text: formData.residentalAddress);
    _yearOfExperienceController = TextEditingController(text: formData.yearOfExperience);
    _passwordController = TextEditingController(text: formData.password);
    _phoneNumberController.text = formData.phoneNumber;
  }

  @override
  void dispose() {
    _fullnameController.dispose();
    _phoneNumberController.dispose();
    _dobController.dispose();
    _emailController.dispose();
    _residentalAddressController.dispose();
    _yearOfExperienceController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _showDatePicker() async {
    final formDataNotifier = ref.read(registerFormDataProvider.notifier);

    DateTime? pickedDate = await showDatePicker(
      context: context,
      firstDate: DateTime(1900),
      lastDate: DateTime.now().subtract(Duration(days: 365 * 18)),
    );
    if (pickedDate != null) {
      String isoDate = pickedDate.toIso8601String();
      _dobController.text = isoDate.substring(0, 10);
      formDataNotifier.updateDob(_dobController.text);
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    final formDataNotifier = ref.read(registerFormDataProvider.notifier);

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Hero(
                tag: "logo",
                child: Image.asset(
                  "assets/logo.gif",
                  width: 0.3 * context.width,
                ),
              ),
              Column(
                children: [
                  CustomTextInput(
                      obscure: false,
                      inputType: TextInputType.name,
                      placeholder: 'Enter Your Full Name',
                      controller: _fullnameController,
                      onChanged: (value) => formDataNotifier.updateFullname(value)),
                  KudumTextField(
                    isObscure: false,
                    inputType: TextInputType.phone,
                    placeholder: 'Enter Your Phone Number',
                    controller: _phoneNumberController,
                    onChanged: (value) => formDataNotifier.updatePhoneNumber(value),
                    enabled: true,
                    prefixIcon: dropdownWidget,
                  ),
                  GestureDetector(
                    onTap: _showDatePicker,
                    child: KudumTextField(
                      inputType: TextInputType.datetime,
                      placeholder: 'Choose Your Date of Birth',
                      controller: _dobController,
                      enabled: false,
                      prefixIcon: const Icon(
                        Icons.calendar_today,
                      ),
                    ),
                  ),
                  CustomTextInput(
                      obscure: false,
                      inputType: TextInputType.emailAddress,
                      placeholder: 'Enter Your Email Address',
                      controller: _emailController,
                      onChanged: (value) => formDataNotifier.updateEmail(value)),
                  CustomTextInput(
                      obscure: false,
                      inputType: TextInputType.streetAddress,
                      placeholder: 'Enter Your Residental Address',
                      controller: _residentalAddressController,
                      onChanged: (value) => formDataNotifier.updateResidentalAddress(value)),
                  CustomTextInput(
                      obscure: false,
                      inputType: const TextInputType.numberWithOptions(signed: false, decimal: false),
                      placeholder: 'Driving Year of Experience',
                      controller: _yearOfExperienceController,
                      onChanged: (value) => formDataNotifier.updateYearOfExperience(value)),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomTextInput(
                        obscure: true,
                        inputType: TextInputType.visiblePassword,
                        placeholder: 'Enter Your Password',
                        controller: _passwordController,
                        onChanged: (value) => formDataNotifier.updatePassword(value),
                  ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8.0),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "• At least 8 characters",
                                style: TextStyle(color: kPrimaryColor),
                              ),
                              Text(
                                "• At least one uppercase letter and one number",
                                style: TextStyle(color: kPrimaryColor),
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
                  KudumButton(
                    text: "NEXT",
                    type: ButtonType.primary,
                    onPressed: () => context.push(RegisterVehicleScreen.route),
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
                      "Want to Become a Driver? ",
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
