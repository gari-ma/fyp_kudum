import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:kudum_driver/api/auth_api.dart';
import 'package:kudum_driver/api/config/exceptions.dart';
import 'package:kudum_driver/api/impl/remote_auth_api.dart';
import 'package:kudum_driver/common/notifications.dart';
import 'package:kudum_driver/consts.dart';
import 'package:kudum_driver/screens/signup/provider/form_data_provider.dart';
import 'package:kudum_driver/utils/extensions.dart';
import 'package:kudum_driver/widgets/buttons.dart';

class RegisterEndScreen extends ConsumerStatefulWidget {
  static const route = "/register/end";

  const RegisterEndScreen({super.key});

  @override
  ConsumerState<RegisterEndScreen> createState() => _RegisterEndScreenState();
}

class _RegisterEndScreenState extends ConsumerState<RegisterEndScreen> {
  final AuthApi _registerApi = RemoteAuthApi();
  List<String> failedMessages = [];

  @override
  Widget build(BuildContext context) {
    final formData = ref.watch(registerFormDataProvider);

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Hero(
                tag: "logo",
                child: Image.asset(
                  "assets/logo.gif",
                  width: 0.3 * MediaQuery.of(context).size.width,
                ),
              ),
              Container(
                width: MediaQuery.of(context).size.width,
                padding: const EdgeInsets.all(10),
                margin: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.green,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.info,
                      color: Colors.white,
                      size: 30,
                    ),
                    SizedBox(height: 10),
                    Padding(
                      padding: EdgeInsets.all(5.0),
                      child: Text(
                        "You will receive an email when your documents are verified. It will take us 1 business day to verify your information and provide you access to the Driver/Rider app.",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              // const SizedBox(height: 20),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10.0),
                    child: Column(
                      children: [
                        _buildInfoSection('VERIFY YOUR INFORMATION', [
                          _buildInfoRow('Full Name', formData.fullname),
                          _buildInfoRow('Phone Number', formData.phoneNumber),
                          _buildInfoRow('Date of Birth', formData.dob),
                          _buildInfoRow('Email', formData.email),
                          _buildInfoRow('Residential Address', formData.residentalAddress),
                          _buildInfoRow('Years of Experience', formData.yearOfExperience),
                        ]),
                        const SizedBox(height: 16.0),
                        _buildInfoSection('Vehicle Details', [
                          _buildInfoRow('Vehicle Type', formData.vehicleType.toString()), // Adjust display if needed
                          _buildImageRow('PP Size Photo', formData.ppSizePhotoUrl),
                          _buildImageRow('Vehicle Photo', formData.vehiclePhotoUrl),
                          _buildImageRow('Licence Photo', formData.licencePhotoUrl),
                          _buildImageRow('Proof of Insurance', formData.proofOfInsuranceUrl),
                          _buildImageRow('Bluebook', formData.bluebookUrl),
                          _buildInfoRow('Vehicle Number', formData.vehicleNumber),
                          _buildInfoRow('Licence Number', formData.licenceNumber),
                        ]),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  failedMessages.isEmpty
                      ? Container()
                      : Container(
                          width: context.width,
                          padding: const EdgeInsets.all(10),
                          margin: const EdgeInsets.all(10),
                          decoration: const BoxDecoration(
                            color: Colors.red,
                          ),
                          child: Column(
                            children: [
                              const Text(
                                "FAILED TO REGISTER",
                                style: TextStyle(
                                  color: kPrimaryColor,
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              for (var item in failedMessages)
                                Text(
                                  item,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                            ],
                          ),
                        ),
                  KudumButton(
                    text: "CONFIRM REGESTRATION",
                    type: ButtonType.primary,
                    onPressed: () => _confirmRegistration(context),
                  )
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoSection(String title, List<Widget> infoRows) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          title,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.blueGrey[800],
          ),
        ),
        const SizedBox(height: 8.0),
        ...infoRows,
      ],
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                color: Colors.blueGrey[700],
              ),
            ),
          ),
          const SizedBox(width: 8.0),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: TextStyle(fontSize: 16, color: Colors.blueGrey[900]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildImageRow(String label, String imageUrl) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Text(
              label,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                color: Colors.blueGrey[700],
              ),
            ),
          ),
          const SizedBox(width: 8.0),
          Expanded(
            child: imageUrl.isNotEmpty
                ? Image.network(
                    imageUrl,
                    height: 100, // Adjust height as needed
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => const Icon(Icons.error, color: Colors.red),
                  )
                : const Text('No Image Available', textAlign: TextAlign.right),
          ),
        ],
      ),
    );
  }

  void _confirmRegistration(BuildContext context) {
    final formData = ref.read(registerFormDataProvider);
    final formData2 = ref.read(registerFormDataProvider.notifier);

    print("Here 1");

    _registerApi.signUp(formData).then((value) {
      print("Here 2");
      if (value == true) {
        failedMessages.clear();
        formData2.clear();
        if (mounted) {
          while(context.canPop()) {
            context.pop();
          }
          context.showSnackBar("Registered Successfully");
        }
        // GoRouter.of(context).popUntil("/login");
      } else {
        failedMessages.clear();
        failedMessages.addAll(["Please check all your information."]);
        setState(() {});
      }
    }).catchError((e) {
      print("Here 3");
      failedMessages.clear();
      if (e is ValidationException) {
        failedMessages.addAll(e.messages);
      }
      failedMessages.addAll(["Please check all your information."]);
      setState(() {});
    });
  }
}
