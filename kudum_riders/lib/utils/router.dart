import 'package:go_router/go_router.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:riders_app/common/notifications.dart';
import 'package:riders_app/consts.dart';
import 'package:riders_app/models/data_to_driver.dart';
import 'package:riders_app/models/service_category_model.dart';
import 'package:riders_app/screens/booking/booking_screen.dart';
import 'package:riders_app/screens/chat/new_chat_screen.dart';
import 'package:riders_app/screens/drivers_selection/driver_selection_screen_model.dart';
import 'package:riders_app/screens/drivers_selection/drivers_selection_screen.dart';
import 'package:riders_app/screens/forget_pw/forget_pw_screen.dart';
import 'package:riders_app/screens/home/home_screen.dart';
import 'package:riders_app/screens/login/login_ui_screen.dart';
import 'package:riders_app/screens/myaccount/my_account_screen.dart';
import 'package:riders_app/screens/on_boarding/on_boarding_screen.dart';
import 'package:riders_app/screens/other_service/other_service_screen.dart';
import 'package:riders_app/screens/payment/payment_status_screen.dart';
import 'package:riders_app/screens/signup/signup_screen.dart';
import 'package:riders_app/screens/splash/splash_screen.dart';

import '../api/impl/remote_current_ride_api.dart';
import '../screens/current_ride/current_ride_screen.dart';

final fRoutes = GoRouter(
  navigatorKey: rootNavigatorKey,
  initialLocation: SplashScreen.route,
  routes: [
    GoRoute(path: SplashScreen.route, builder: (_, __) => const SplashScreen()),
    GoRoute(path: OnBoardingScreen.route, builder: (_, __) => const OnBoardingScreen()),
    GoRoute(path: LoginUiScreen.route, builder: (_, __) => const LoginUiScreen()),
    GoRoute(path: SignupScreen.route, builder: (_, __) => const SignupScreen()),
    GoRoute(path: HomeScreen.route, builder: (_, __) => const HomeScreen()),
    GoRoute(
        path: BookingScreen.route,
        builder: (_, state) => BookingScreen(
              vehicleType: state.extra as VehicleType,
            )),
    GoRoute(path: MyAccountScreen.route, builder: (_, __) => const MyAccountScreen()),
    GoRoute(
        path: DriversSelectionScreen.route,
        builder: (_, state) {
          var data = state.extra! as DriverSelectionScreenModel;
          return DriversSelectionScreen(data);
        }),
    GoRoute(
      path: OtherServiceScreen.route,
      builder: (_, state) {
        var data = state.extra as CategoryModel;
        return OtherServiceScreen(
          categoryModel: data,
        );
      },
    ),
    GoRoute(path: ForgetPwScreen.route, builder: (_, __) => ForgetPwScreen()),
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
