import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:riders_app/common/notifications.dart';
import 'package:riders_app/consts.dart';
import 'package:riders_app/fragments/home/service_category_grid.dart';
import 'package:riders_app/fragments/home/widgets/service_button.dart';
import 'package:riders_app/fragments/home/widgets/payment_waiting.dart';
import 'package:riders_app/providers/base_providers.dart';
import 'package:riders_app/providers/current_ride_req_provider.dart';
import 'package:riders_app/screens/current_ride/current_ride_screen.dart';
import 'package:riders_app/utils/extensions.dart';
import 'package:riders_app/utils/painters.dart';
import 'package:shimmer/shimmer.dart';

import '../../screens/booking/booking_screen.dart';

class HomeTab extends ConsumerWidget {
  const HomeTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentRideAsyncValue = ref.watch(getUserCurrentRideInfoProvider);

    return Scaffold(
      floatingActionButton: currentRideAsyncValue.when(
        data: (currentRide) {
          // Display the floating action button if there's a current ride
          return Container(
            margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  offset: const Offset(0, 4),
                  blurRadius: 12,
                ),
              ],
            ),
            width: double.maxFinite,
            child: Stack(
              children: [
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Dismissible(
                      key: UniqueKey(),
                      direction: DismissDirection.horizontal,
                      confirmDismiss: (direction) async {
                        if (direction == DismissDirection.startToEnd) {
                          try {
                            // Navigate to the current ride screen
                            context.push(CurrentRideScreen.route,
                                extra: currentRide.id);
                          } catch (e) {
                            context.showSnackBar("No rides found");
                          }
                        }
                        return false;
                      },
                      child: Container(
                        width: context.width * 0.8,
                        alignment: Alignment.centerLeft,
                        child: Image.asset(
                          'assets/bike_2.png',
                          width: 45,
                          height: 45,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ],
                ),
                Positioned(
                  left: 80,
                  bottom: 12,
                  child: Shimmer.fromColors(
                    baseColor: kPrimaryColor,
                    highlightColor: kPrimaryColor.withOpacity(0.2),
                    child: Text(
                      'Slide to view current ride',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: Colors.black.withOpacity(0.6),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
        loading: () => const SizedBox(), // Show loading indicator
        error: (error, stack) =>
            const SizedBox(), // Do not display anything on error
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      body: Container(
        color: Colors.white,
        child: SingleChildScrollView(
          child: Column(
            children: [
              Column(
                children: [
                  // Book Your Ride Section
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16.0, vertical: 16.0),
                    child: Container(
                      decoration: BoxDecoration(
                        color: kPrimaryColor,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.08),
                            offset: const Offset(0, 4),
                            blurRadius: 12,
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Title and Book Your Ride Buttons
                          Container(
                            padding: const EdgeInsets.all(16.0),
                            decoration: const BoxDecoration(
                              color: kPrimaryColor,
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(16),
                                topRight: Radius.circular(16),
                              ),
                            ),
                            child: Row(
                              children: [
                                const Icon(
                                  Icons.directions_car,
                                  color: Colors.white,
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Text(
                                    "Book Your Ride",
                                    style: kSubtitle.copyWith(
                                      color: Colors.white,
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                const Icon(
                                  Icons.arrow_drop_down,
                                  color: Colors.white,
                                ),
                              ],
                            ),
                          ),
                          Divider(
                            color: Colors.grey.shade100,
                            height: 0.5,
                            thickness: 0.3,
                          ),
                          kVSpacer10,
                          Padding(
                            padding: const EdgeInsets.only(bottom: 16.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                ServiceButton(
                                  textColor: Colors.white,
                                  title: "Bike",
                                  iconUrl: "assets/bike.png",
                                  onTap: () {
                                    context.push(BookingScreen.route,
                                        extra: VehicleType.motorcycle);
                                  },
                                ),
                                ServiceButton(
                                  textColor: Colors.white,
                                  title: "Cab",
                                  iconUrl: "assets/cab.png",
                                  onTap: () {
                                    context.push(BookingScreen.route,
                                        extra: VehicleType.carJeepVan);
                                  },
                                ),
                                ServiceButton(
                                  textColor: Colors.white,
                                  title: "Scooter",
                                  iconUrl: "assets/scooty.png",
                                  onTap: () {
                                    context.push(BookingScreen.route,
                                        extra: VehicleType.scooter);
                                  },
                                ),
                                ServiceButton(
                                  textColor: Colors.white,
                                  title: "Tuktuk",
                                  iconUrl: "assets/tuktuk.png",
                                  onTap: () {
                                    context.push(BookingScreen.route,
                                        extra: VehicleType.rickshaw);
                                  },
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const ServiceCategoryGrid(),

                  // Have to show payments
                  const PaymentWaiting(),

                  const SizedBox(
                    height: 50,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
