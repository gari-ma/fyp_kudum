import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:kudum_driver/common/location_update_service.dart';
import 'package:kudum_driver/common/notifications.dart';
import 'package:kudum_driver/pigeons/location_service.dart';
import 'package:kudum_driver/providers/base_providers.dart';
import 'package:kudum_driver/screens/current_ride/current_ride_screen.dart';
import 'package:kudum_driver/screens/home/profile_info.dart';
import 'package:kudum_driver/screens/home/subscription_section.dart';
import 'package:kudum_driver/screens/home/tabs_section.dart';
import 'package:kudum_driver/utils/extensions.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../consts.dart';
import '../login/login_screen.dart';
import '../ride_request/ride_request.dart';
import 'earnings_section.dart';

class HomeScreen extends ConsumerStatefulWidget {
  static const route = "/home";

  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  Future<void> _viewCurrentRide() async {
    try {
      final refr = ref.read(rideApiProvider);
      var val = await refr.getCurrentRide();
      context.push(CurrentRideScreen.route, extra: val.id);
    } catch (e) {
      context.showSnackBar("No any rides found");
    }
  }

  @override
  void initState() {
    // Start the Location Service which will start sending driver current location
    LocationService locationService = LocationService();
    locationService.startLocationUpdates("5");
    LocationUpdateListener.setUp(DriverLocationUpdateForNonRideListener2());

    final refr = ref.read(rideApiProvider);
    refr.getCurrentRide().then((ride) {
      SEND_LOCATION_TO_RIDE = true;
      SEND_LOCATION_TO_RIDE_ID = ride.id;
    }).catchError((err) {
      SEND_LOCATION_TO_RIDE = false;
      SEND_LOCATION_TO_RIDE_ID = null;
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          ' Dashboard',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: kPrimaryColor,
        actions: [
          IconButton(
            icon: const Icon(
              Icons.logout,
              color: Colors.white,
            ),
            onPressed: () async {
              // also delete all user infos
              final SharedPreferences prefs =
                  await SharedPreferences.getInstance();
              await prefs.remove("access_token");
              await prefs.remove("refresh_token");
              await prefs.remove("uid");

              if (context.mounted) {
                while (context.canPop()) {
                  context.pop();
                }
                context.pushReplacement(LoginScreen.route);
              }
            },
          ),
        ],
      ),
      body: const Stack(
        children: [
          CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Visibility(
                  visible: true,
                  maintainState: true,
                  child: ProfileInfo(),
                ),
              ),
              SliverToBoxAdapter(
                child: Divider(height: 1),
              ),
              // SliverToBoxAdapter(
              //   child:
              //        const SubscriptionSection(),
              // ),
              // SliverToBoxAdapter(
              //   child: _isFullScreen ? Container() : const Divider(height: 1),
              // ),
              SliverToBoxAdapter(
                child: EarningsSection(),
              ),
              SliverFillRemaining(
                child: TabContent(),
              ),
            ],
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.green,
        onPressed: _viewCurrentRide,
        child: const Icon(
          Icons.drive_eta,
          color: Colors.white,
        ),
      ),
    );
  }
}
