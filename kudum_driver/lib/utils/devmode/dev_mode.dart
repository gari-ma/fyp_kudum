import 'package:flutter/material.dart';
import 'package:kudum_driver/consts.dart';
import 'package:kudum_driver/widgets/buttons.dart';
import 'package:kudum_driver/widgets/inputs.dart';
import 'package:shake_detector/shake_detector.dart';

class DevMode extends StatelessWidget {
  final Widget child;

  const DevMode({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return ShakeDetectWrap(
      enabled: DEV_MODE,
      minimumShakeCount: 5,
      onShake: () {
        Navigator.push(context,
            MaterialPageRoute(builder: (_) => const DevModeConfiguration()));
      },
      child: child,
    );
  }
}

class DevModeConfiguration extends StatefulWidget {
  const DevModeConfiguration({super.key});

  @override
  State<DevModeConfiguration> createState() => _DevModeConfigurationState();
}

class _DevModeConfigurationState extends State<DevModeConfiguration> {
  final TextEditingController serverUrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("DEV MODE"),
        centerTitle: true,
      ),
      body: Column(
        children: [
          KudumTextField(
            placeholder: "Enter the server url",
            controller: serverUrl,
            enabled: true,
            prefixIcon: const Icon(Icons.link),
          ),
          KudumButton(
            text: "Change Configuration",
            type: ButtonType.primary,
            onPressed: () {
              kMainApiBaseUrl = serverUrl.text;
            },
          ),
        ],
      ),
    );
  }
}
