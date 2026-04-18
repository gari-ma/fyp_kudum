import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kudum_driver/providers/driver_info_provider.dart';

class MyAccountScreen extends ConsumerStatefulWidget {
  static const route = "/myAccount";

  const MyAccountScreen({super.key});

  @override
  ConsumerState<MyAccountScreen> createState() => _MyAccountScreenState();
}

class _MyAccountScreenState extends ConsumerState<MyAccountScreen> {
  @override
  Widget build(BuildContext context) {
    var driverAndVehicleInfo = ref.watch(userAndVehicleInfoProvider);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        title: const Text(
          "Account & Settings",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: driverAndVehicleInfo.when(
        data: (data) {
          final driver = data.$1;
          final vehicle = data.$2;

          return SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _infoCard(
                  child: Column(
                    children: [
                      _profileTile(
                        imageUrl: driver.ppPhoto,
                        name: driver.name,
                        subtitle: driver.email,
                        isOnline: driver.isOnline,
                      ),
                      const SizedBox(height: 12),
                      _infoRow("Phone", driver.phone),
                      _infoRow("Address", driver.residentialAddress),
                      _infoRow(
                          "Years of Experience", "${driver.driverYearsExperience}"),
                      _infoRow("User Type", driver.userType ? 'Driver' : 'Other'),
                      _infoRow(
                          "Location", "${driver.latitude}, ${driver.longitude}"),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                // Vehicle Information Section
                _sectionHeader("Vehicle Information"),
                _infoCard(
                  child: Column(
                    children: [
                      _vehicleTile(
                        imageUrl: vehicle.photo,
                        vehicleType: vehicle.vehicleType,
                        vehicleNumber: vehicle.vehicleNumber,
                      ),
                      const SizedBox(height: 12),
                      _infoRow("Licence Number", vehicle.licenceNumber),
                      _documentPreview("Proof of Insurance", vehicle.proofOfInsurance),
                      _documentPreview("Licence Photo", vehicle.licencePhoto),
                      _documentPreview(
                          "Vehicle Registration", vehicle.vehicleRegistrationPhoto),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
        loading: () => const Center(
          child: CircularProgressIndicator(color: Colors.black),
        ),
        error: (error, stack) => Center(
          child: Text(
            "Error: $error",
            style: const TextStyle(color: Colors.red, fontSize: 16),
          ),
        ),
      ),
    );
  }

  Widget _sectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: Colors.black,
        ),
      ),
    );
  }

  Widget _infoCard({required Widget child}) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(16),
      child: child,
    );
  }

  Widget _profileTile({
    required String imageUrl,
    required String name,
    required String subtitle,
    required bool isOnline,
  }) {
    return Row(
      children: [
        CircleAvatar(
          backgroundImage: NetworkImage(imageUrl),
          radius: 30,
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: const TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
        ),
        // Container(
        //   padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        //   decoration: BoxDecoration(
        //     color: isOnline ? Colors.green.shade100 : Colors.red.shade100,
        //     borderRadius: BorderRadius.circular(8),
        //   ),
        //   child: Text(
        //     isOnline ? "Online" : "Offline",
        //     style: TextStyle(
        //       color: isOnline ? Colors.green : Colors.red,
        //       fontSize: 12,
        //       fontWeight: FontWeight.w500,
        //     ),
        //   ),
        // ),
      ],
    );
  }

  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "$label: ",
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: Colors.black,
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 14,
                color: Colors.grey,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Widget _vehicleTile({
    required String imageUrl,
    required String vehicleType,
    required String vehicleNumber,
  }) {
    return Row(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.network(
            imageUrl,
            width: 60,
            height: 60,
            fit: BoxFit.cover,
          ),
        ),
        const SizedBox(width: 16),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              vehicleType,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              vehicleNumber,
              style: const TextStyle(
                fontSize: 14,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _documentPreview(String label, String imageUrl) {
    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.network(
              imageUrl,
              width: double.infinity,
              height: 150,
              fit: BoxFit.cover,
            ),
          ),
        ],
      ),
    );
  }
}
