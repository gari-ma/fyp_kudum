import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:kudum_driver/common/notifications.dart';
import 'package:kudum_driver/consts.dart';
import 'package:kudum_driver/models/data_from_current_ride.dart';
import 'package:kudum_driver/providers/base_providers.dart';
import 'package:kudum_driver/providers/current_ride_provider.dart';
import 'package:kudum_driver/widgets/buttons.dart';
import 'package:qr_flutter/qr_flutter.dart';

class PaymentStatusScreen extends ConsumerWidget {
  static const route = "/payment/status";
  final int rideId;

  const PaymentStatusScreen({
    super.key,
    required this.rideId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final data = ref.watch(getCurrentRideProvider(rideId));

    return Scaffold(
      appBar: AppBar(
        backgroundColor: kPrimaryColor,
        title: const Text(
          "Payment Status",
          style: TextStyle(
            color: Colors.white,
          ),
        ),
        iconTheme: const IconThemeData(
          color: Colors.white,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: data.when(
          skipLoadingOnReload: false,
          data: (ride) => _buildRideInfo(ride, ref),
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (err, stack) => Center(child: Text('Error: $err')),
        ),
      ),
    );
  }

  Widget _buildRideInfo(DataFromCurrentRide ride, WidgetRef ref) {
    return Builder(builder: (context) {
      return SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: QrImageView(
                data: ride.toQrJson().toString(),
                version: QrVersions.auto,
                size: 150.0,
              ),
            ),
            const Text(
              "Ride Payment & Information",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),

            // Payment Status Section
            ListTile(
              leading: Icon(
                _getPaymentStatusIcon(ride.paymentStatus),
                color: _getPaymentStatusColor(ride.paymentStatus),
                size: 36,
              ),
              title: const Text(
                "Payment Status",
                style: TextStyle(fontSize: 18),
              ),
              subtitle: Text(
                _getPaymentStatusText(ride.paymentStatus),
                style: TextStyle(
                  color: _getPaymentStatusColor(ride.paymentStatus),
                ),
              ),
            ),
            // Payment Button
            if (ride.paymentStatus.toUpperCase() == "PENDING")
              KudumButton(
                text: _getPaymentButtonText(ride.paymentStatus),
                type: ButtonType.primary,
                onPressed: () {
                  // when clicked, mark as paid from customer
                  showDialog(
                      context: context,
                      builder: (_) => const Center(
                            child: CircularProgressIndicator(),
                          ));
                  ref.read(rideApiProvider).updatePaymentStatus(rideId, "Completed").then((c) {
                    context.pop();
                    ref.invalidate(getDriverRidesProvider);
                    ref.invalidate(getCurrentRideProvider(rideId));
                  });
                },
              ),
            const Divider(),
            // Ride Information Section
            _buildSectionTitle("Ride Information"),
            _buildRideDetailRow("From", "${ride.fromLatitude}, ${ride.fromLongitude}"),
            _buildRideDetailRow("To", "${ride.toLatitude}, ${ride.toLongitude}"),
            _buildRideDetailRow("Estimated Distance", "${ride.estimatedDistance} km"),
            _buildRideDetailRow("Estimated Duration", "${ride.estimatedDuration} min"),
            if (ride.actualDistance != null) _buildRideDetailRow("Actual Distance", "${ride.actualDistance} km"),
            if (ride.actualDuration != null) _buildRideDetailRow("Actual Duration", "${ride.actualDuration} min"),
            _buildRideDetailRow("Fare", "NRS. ${ride.price}"),
            _buildRideDetailRow("Ride Date", ride.rideTimestamp.toString()),

            const SizedBox(height: 10),
            const Divider(),

            // Payment Information Section
            _buildSectionTitle("Payment Information"),
            _buildRideDetailRow("Payment Method", ride.paymentMethod ?? "Not provided"),
            _buildRideDetailRow("Status", ride.status),

            const SizedBox(height: 10),
            const Divider(),

            // Driver Information Section
            _buildSectionTitle("Rider Details"),
            _buildRideDetailRow("Rider Name", ride.customer.fullname),
            if (ride.driverArrivalTime != null) _buildRideDetailRow("Driver Arrival Time", ride.driverArrivalTime.toString()),
          ],
        ),
      );
    });
  }

  IconData _getPaymentStatusIcon(String status) {
    switch (status.toUpperCase()) {
      case 'PENDING':
        return Icons.error_outline;
      case 'DONE_BY_CUSTOMER':
        return Icons.hourglass_bottom;
      case 'COMPLETED':
        return Icons.check_circle_outline;
      default:
        return Icons.error_outline;
    }
  }

  Color _getPaymentStatusColor(String status) {
    switch (status.toUpperCase()) {
      case 'PENDING':
        return Colors.red;
      case 'DONE_BY_CUSTOMER':
        return Colors.orange;
      case 'COMPLETED':
        return Colors.green;
      default:
        return Colors.grey;
    }
  }

  String _getPaymentStatusText(String status) {
    switch (status.toUpperCase()) {
      case 'PENDING':
        return "Pending Payment";
      case 'DONE_BY_CUSTOMER':
        return "Waiting for Confirmation";
      case 'COMPLETED':
        return "Payment Complete";
      default:
        return "Unknown Status";
    }
  }

  String _getPaymentButtonText(String status) {
    switch (status.toUpperCase()) {
      case 'PENDING':
        return "Mark as Paid";
      case 'DONE_BY_CUSTOMER':
        return "Waiting for Confirmation";
      case 'COMPLETED':
        return "Payment Completed";
      default:
        return "Unknown Status";
    }
  }

  Widget _buildRideDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.black54,
            ),
          ),
          Flexible(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: Colors.black87,
              ),
              textAlign: TextAlign.end,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Colors.black87,
        ),
      ),
    );
  }
}
