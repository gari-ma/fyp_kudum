import 'package:go_router/go_router.dart';
import 'package:kudum_driver/common/notifications.dart';
import 'package:kudum_driver/screens/chat/new_chat_screen.dart';
import 'package:kudum_driver/screens/home/home_screen.dart';
import 'package:kudum_driver/screens/login/login_screen.dart';
import 'package:kudum_driver/screens/myaccount/my_account_screen.dart';
import 'package:kudum_driver/screens/payment/payment_status_screen.dart';
import 'package:kudum_driver/screens/signup/register_begin_screen.dart';
import 'package:kudum_driver/screens/signup/register_end_screen.dart';
import 'package:kudum_driver/screens/signup/register_vehicle_screen.dart';
import 'package:kudum_driver/screens/splash/splash_screen.dart';

import '../screens/chat/chat_screen.dart';
import '../screens/current_ride/current_ride_screen.dart';
import '../screens/ride_request/ride_request.dart';

final fRoutes = GoRouter(
  navigatorKey: rootNavigatorKey,
  routes: [
    GoRoute(path: SplashScreen.route, builder: (_, __) => const SplashScreen()),
    GoRoute(path: LoginScreen.route, builder: (_, __) => const LoginScreen()),
    GoRoute(path: RegisterBeginScreen.route, builder: (_, __) => const RegisterBeginScreen()),
    GoRoute(path: HomeScreen.route, builder: (_, __) => const HomeScreen()),
    GoRoute(path: MyAccountScreen.route, builder: (_, __) => MyAccountScreen()),
    GoRoute(path: RegisterVehicleScreen.route, builder: (_, __) => const RegisterVehicleScreen()),
    GoRoute(path: RegisterEndScreen.route, builder: (_, __) => const RegisterEndScreen()),
    GoRoute(
      path: RideDetailsScreen.route,
      builder: (context, state) {
        // final rideDetails = state.extra as Map<String, dynamic>;
        return const RideDetailsScreen();
      },
    ),
    GoRoute(
        path: CurrentRideScreen.route,
        builder: (_, state) {
          var id = state.extra as int;
          return CurrentRideScreen(rideId: id);
        }),
    GoRoute(
        path: ChatScreen.route,
        builder: (_, state) => ChatScreen(
              rideId: state.extra as int,
            )),
    GoRoute(
        path: PaymentStatusScreen.route,
        builder: (_, state) => PaymentStatusScreen(
              rideId: state.extra as int,
            )),
  ],
);
