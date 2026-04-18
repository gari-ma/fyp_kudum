import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:riders_app/consts.dart';
import 'package:riders_app/models/data_from_current_ride_model.dart';
import 'package:riders_app/models/review_model.dart';
import 'package:riders_app/providers/base_providers.dart';
import 'package:riders_app/providers/current_ride_req_provider.dart';
import 'package:riders_app/providers/user_data_provider.dart';
import 'package:riders_app/widgets/buttons.dart';
import 'package:riders_app/widgets/inputs.dart';

class PaymentStatusScreen extends ConsumerStatefulWidget {
  static const route = "/payment/status";
  final int rideId;

  const PaymentStatusScreen({
    super.key,
    required this.rideId,
  });

  @override
  ConsumerState<PaymentStatusScreen> createState() => _PaymentStatusScreenState();
}

class _PaymentStatusScreenState extends ConsumerState<PaymentStatusScreen> {

  int selectedRating = 0;
  TextEditingController reviewController = TextEditingController();


  @override
  Widget build(BuildContext context) {
    final data = ref.watch(getCurrentRideProvider(widget.rideId));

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
          data: (ride) => _buildRideInfo(ride),
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (err, stack) => Center(child: Text('Error: $err')),
        ),
      ),
    );
  }

  void _showReviewAndRatings(DataFromCurrentRide data) {
    final reviewApi = ref.read(reviewApiProvider);
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (BuildContext context) {

        return StatefulBuilder(
            builder: (context, setState) {
              return Padding(
                padding: EdgeInsets.only(
                  left: 16.0,
                  right: 16.0,
                  top: 16.0,
                  // Adjusts bottom padding based on keyboard visibility
                  bottom: MediaQuery.of(context).viewInsets.bottom + 16.0,
                ),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        "Rate Your Ride",
                        style: kSubtitle.copyWith(color: Colors.black),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(5, (index) {
                          return IconButton(
                            icon: Icon(
                              index < selectedRating ? Icons.star : Icons.star_border,
                              color: Colors.amber,
                              size: 32,
                            ),
                            onPressed: () {
                              selectedRating = index + 1;
                              setState(() {});
                            },
                          );
                        }),
                      ),
                      const SizedBox(height: 16),
                      KudumTextField(
                        placeholder: "Write your review",
                        controller: reviewController,
                        enabled: true,
                        prefixIcon: const Icon(Icons.add),
                        maxLines: 3,
                      ),
                      kVSpacer16,
                      KudumButton(
                        text: "Submit",
                        type: ButtonType.secondary,
                        onPressed: () {

                          final reviewText = reviewController.text;
                          final userData = ref.watch(fetchUserDataProvider).value;

                          reviewApi.submitReview(ReviewModel(
                            review: reviewText,
                            stars: selectedRating,
                            rideId: widget.rideId,
                            driverId: data.driver.id,
                            customerId: userData!.id!,
                          ));

                          // Navigator.pop(context);
                        },
                      ),
                      kVSpacer16,
                    ],
                  ),
                ),
              );
            }
        );
      },
    );
  }

  Widget _buildRideInfo(DataFromCurrentRide ride) {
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

          // rating
          KudumButton(text: "Rating", type: ButtonType.secondary, onPressed: () {
            _showReviewAndRatings(ride);
          }),

          // Ride Information Section
          _buildSectionTitle("Ride Information"),
          _buildRideDetailRow("From", "${ride.fromLatitude}, ${ride.fromLongitude}"),
          _buildRideDetailRow("To", "${ride.toLatitude}, ${ride.toLongitude}"),
          _buildRideDetailRow("Estimated Distance", "${ride.estimatedDistance} km"),
          _buildRideDetailRow("Estimated Duration", "${ride.estimatedDuration} min"),
          if (ride.actualDistance != null) _buildRideDetailRow("Actual Distance", "${ride.actualDistance} km"),
          if (ride.actualDuration != null) _buildRideDetailRow("Actual Duration", "${ride.actualDuration} min"),
          _buildRideDetailRow("Fare", "\$${ride.price}"),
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
          _buildSectionTitle("Driver Details"),
          _buildRideDetailRow("Driver Name", ride.driver.name),
          if (ride.driverArrivalTime != null) _buildRideDetailRow("Driver Arrival Time", ride.driverArrivalTime.toString()),
        ],
      ),
    );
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

  Color _getPaymentButtonColor(String status) {
    switch (status.toUpperCase()) {
      case 'PENDING':
        return kPrimaryColor;
      case 'DONE_BY_CUSTOMER':
        return Colors.orange;
      case 'COMPLETED':
        return Colors.grey;
      default:
        return Colors.grey;
    }
  }

  // Other UI components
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
