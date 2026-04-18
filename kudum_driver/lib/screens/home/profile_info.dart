import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:kudum_driver/models/driver_model.dart';
import 'package:kudum_driver/models/vehicle_model.dart';
import 'package:kudum_driver/providers/driver_info_provider.dart';
import 'package:kudum_driver/screens/myaccount/my_account_screen.dart';

import 'go_online_button.dart';

class ProfileInfo extends ConsumerWidget {
  const ProfileInfo({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    var driverInfo = ref.watch(userAndVehicleInfoProvider);

    return driverInfo.when(
      data: (data) => ui(data.$1, data.$2),
      error: (_, __) => const Text("Error"),
      loading: () => const Center(child: CircularProgressIndicator()),
    );
  }

  Widget ui(Driver data, Vehicle d1) {
    return Builder(
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              GestureDetector(
                onTap: () {
                  context.push(MyAccountScreen.route);
                },
                child: CircleAvatar(
                  radius: 30,
                  backgroundImage: NetworkImage(data.ppPhoto),
                ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(data.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                  const SizedBox(height: 4),
                  Text(data.residentialAddress, style: const TextStyle(color: Colors.grey)),
                  const SizedBox(height: 8),
                  GoOnlineButton(
                    isOnline: data.isOnline,
                  ),
                ],
              ),
            ],
          ),
        );
      }
    );
  }
}
