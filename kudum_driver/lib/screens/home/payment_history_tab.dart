import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:kudum_driver/models/data_from_current_ride.dart';
import 'package:kudum_driver/providers/current_ride_provider.dart';
import 'package:kudum_driver/screens/payment/payment_status_screen.dart';

class PaymentHistoryTab extends ConsumerStatefulWidget {
  const PaymentHistoryTab({super.key});

  @override
  ConsumerState<PaymentHistoryTab> createState() => _PaymentHistoryTabState();
}

class _PaymentHistoryTabState extends ConsumerState<PaymentHistoryTab> {
  // Define filter options
  String _selectedFilter = 'Per Ride';
  final List<String> _filterOptions = ['Per Ride', 'Per Month', 'Per Year'];

  @override
  Widget build(BuildContext context) {
    final data = ref.watch(getDriverRidesProvider(paymentStatus: "Completed"));

    return Column(
      children: [
        // Total Earnings and Filter Icon
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Total Earnings
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Total Earnings',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 4),
                  data.when(
                    data: (innerData) {
                      final totalEarnings = innerData.fold<double>(0, (sum, ride) => sum + double.parse(ride.price));
                      return Text(
                        'NPR $totalEarnings',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue.shade700,
                        ),
                      );
                    },
                    error: (_, __) => const Text("N/A"),
                    loading: () => const CircularProgressIndicator(),
                  ),
                ],
              ),
              // Filter Icon
              IconButton(
                icon: const Icon(
                  Icons.filter_list,
                  color: Colors.blue,
                  size: 28,
                ),
                onPressed: () {
                  _showFilterDialog(context);
                },
              ),
            ],
          ),
        ),

        // Refreshable List of Payment History
        Expanded(
          child: RefreshIndicator(
            onRefresh: () => ref.refresh(getDriverRidesProvider(paymentStatus: "Completed").future),
            child: data.when(
              data: (innerData) {
                // Group data based on selected filter
                List<MapEntry<String, List<DataFromCurrentRide>>> groupedData;

                if (_selectedFilter == 'Per Ride') {
                  groupedData = innerData.map((ride) => MapEntry('Ride ${ride.id}', [ride])).toList();
                } else if (_selectedFilter == 'Per Month') {
                  groupedData = _groupByMonth(innerData);
                } else {
                  groupedData = _groupByYear(innerData);
                }

                return ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: groupedData.length,
                  itemBuilder: (context, index) {
                    final entry = groupedData[index];
                    final groupKey = entry.key;
                    final ridesInGroup = entry.value;

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Group Label (e.g., month or year)
                        Padding(
                          padding: const EdgeInsets.only(top: 12, bottom: 6),
                          child: Text(
                            groupKey,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                        ),
                        Column(
                          children: ridesInGroup.map((ride) {
                            return GestureDetector(
                              onTap: () {
                                context.push(PaymentStatusScreen.route, extra: ride.id);
                              },
                              child: Padding(
                                padding: const EdgeInsets.symmetric(vertical: 8),
                                child: Row(
                                  children: [
                                    // Small Earnings Icon
                                    Container(
                                      padding: const EdgeInsets.all(6),
                                      decoration: BoxDecoration(
                                        color: Colors.green.withOpacity(0.2),
                                        shape: BoxShape.circle,
                                      ),
                                      child: const Icon(
                                        Icons.attach_money,
                                        color: Colors.green,
                                        size: 20,
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    // Ride Earnings Information
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          const Text(
                                            'Earnings',
                                            style: TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w500,
                                              color: Colors.black87,
                                            ),
                                          ),
                                          const SizedBox(height: 2),
                                          Text(
                                            'NPR ${ride.price}',
                                            style: TextStyle(
                                              fontSize: 18,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.green.shade700,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    // Arrow Icon for Next
                                    const Icon(
                                      Icons.arrow_forward_ios,
                                      size: 16,
                                      color: Colors.grey,
                                    ),
                                  ],
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      ],
                    );
                  },
                );
              },
              error: (_, __) => const Center(child: Text("Error loading rides")),
              loading: () => const Center(child: CircularProgressIndicator()),
            ),
          ),
        ),
      ],
    );
  }

  // Group rides by month
  List<MapEntry<String, List<DataFromCurrentRide>>> _groupByMonth(List<DataFromCurrentRide> rides) {
    Map<String, List<DataFromCurrentRide>> grouped = {};

    for (var ride in rides) {
      final month = DateFormat.yMMMM().format(ride.rideTimestamp);
      grouped[month] ??= [];
      grouped[month]!.add(ride);
    }

    return grouped.entries.toList();
  }

  // Group rides by year
  List<MapEntry<String, List<DataFromCurrentRide>>> _groupByYear(List<DataFromCurrentRide> rides) {
    Map<String, List<DataFromCurrentRide>> grouped = {};

    for (var ride in rides) {
      final year = DateFormat.y().format(ride.rideTimestamp);
      grouped[year] ??= [];
      grouped[year]!.add(ride);
    }

    return grouped.entries.toList();
  }

  // Show filter selection dialog
  void _showFilterDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return SimpleDialog(
          title: const Text('Select Filter'),
          children: _filterOptions.map((filter) {
            return SimpleDialogOption(
              onPressed: () {
                setState(() {
                  _selectedFilter = filter;
                });
                Navigator.pop(context);
              },
              child: Text(filter),
            );
          }).toList(),
        );
      },
    );
  }
}
