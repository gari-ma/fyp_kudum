import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:kudum_driver/consts.dart';
import 'package:kudum_driver/providers/current_ride_provider.dart';
import 'package:kudum_driver/screens/payment/payment_status_screen.dart';

class OldRidesTab extends ConsumerWidget {
  const OldRidesTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final data = ref.watch(getDriverRidesProvider());

    return RefreshIndicator(
      onRefresh: () => ref.refresh(getDriverRidesProvider().future),
      child: data.when(
        data: (innerData) => ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: innerData.length,
          itemBuilder: (context, index) {
            final ride = innerData[index];
            final cityFrom = getCityFromCoordinates(double.parse(ride.fromLatitude), double.parse(ride.fromLongitude));
            final cityTo = getCityFromCoordinates(double.parse(ride.toLatitude), double.parse(ride.toLongitude));

            return GestureDetector(
              onTap: () {
                context.push(PaymentStatusScreen.route, extra: ride.id);
              },
              child: FutureBuilder<String>(
                future: cityFrom,
                builder: (context, snapshotFrom) {
                  return FutureBuilder<String>(
                    future: cityTo,
                    builder: (context, snapshotTo) {
                      return Container(
                        margin: const EdgeInsets.symmetric(vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.15),
                              spreadRadius: 1,
                              blurRadius: 4,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: Colors.blue.withOpacity(0.08),
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.directions_car,
                                  color: Colors.blue,
                                  size: 36,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Ride from ${snapshotFrom.data ?? 'Loading...'} to ${snapshotTo.data ?? 'Loading...'}',
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 16,
                                        color: Colors.black87,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      'Completed on: ${ride.rideTimestamp.toLocal().toString().split(' ')[0]}',
                                      style: const TextStyle(
                                        fontSize: 13,
                                        color: Colors.black54,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      'Estimated Distance: ${ride.estimatedDistance} km',
                                      style: const TextStyle(
                                        fontSize: 13,
                                        color: Colors.black54,
                                      ),
                                    ),
                                    const SizedBox(height: 10),
                                    SingleChildScrollView(
                                      scrollDirection: Axis.horizontal,
                                      child: Row(
                                        children: [
                                          Container(
                                            padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 10),
                                            decoration: BoxDecoration(
                                              color: Colors.green.shade50,
                                              borderRadius: BorderRadius.circular(16),
                                            ),
                                            child: Text(
                                              'NPR ${ride.price}',
                                              style: TextStyle(
                                                fontWeight: FontWeight.w600,
                                                fontSize: 15,
                                                color: Colors.green.shade700,
                                              ),
                                            ),
                                          ),
                                          const SizedBox(width: 8),
                                          Container(
                                            padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 10),
                                            decoration: BoxDecoration(
                                              color: _getPaymentStatusColor(ride.paymentStatus),
                                              borderRadius: BorderRadius.circular(16),
                                            ),
                                            child: Text(
                                              _getPaymentStatusText(ride.paymentStatus),
                                              style: const TextStyle(
                                                fontWeight: FontWeight.w600,
                                                fontSize: 14,
                                                color: Colors.white,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            );
          },
        ),
        error: (_, __) => const Center(child: Text("Error loading rides")),
        loading: () => const Center(child: CircularProgressIndicator()),
      ),
    );
  }

  Color _getPaymentStatusColor(String status) {
    switch (status.toUpperCase()) {
      case 'PENDING':
        return Colors.redAccent;
      case 'DONE_BY_CUSTOMER':
        return Colors.orangeAccent;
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
}
