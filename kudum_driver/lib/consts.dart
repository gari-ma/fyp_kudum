import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:geocoding/geocoding.dart';
import 'package:google_fonts/google_fonts.dart';

const bool DEV_MODE = true;
bool SEND_LOCATION_TO_RIDE = false;
int? SEND_LOCATION_TO_RIDE_ID = null;

// Notifications
final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();

// API constants



String kMainApiBaseUrl = "https://cf2d-2407-1400-aa61-9718-447b-9c41-3e9a-866c.ngrok-free.app";
const kRegisterEndpoint = "/register/driver";
const kLoginEndpoint = "/auth/login/driver";
const kCategoriesEndpoint = "/categories";
const kCheckAccessTokenEndpoint = '/auth/ping';
const revokeTokenEndpoint = '/auth/refresh-token';
const patchCustomerEndpoint = '/customer';
const kReviewEndpoint = '/reviews/driver';

final kFontFamily = GoogleFonts.openSans().fontFamily;

final kAppLightTheme = ThemeData(
  colorScheme: ColorScheme.fromSeed(seedColor: kPrimaryColor),
  fontFamily: kFontFamily,
  scaffoldBackgroundColor: Colors.white,
);

// Assets
const kAssetAppLogoGif = "assets/logo.png";

// Colors
const Color kPrimaryColor = Color(0xFF356860);

const kHSpacer2 = SizedBox(width: 2);
const kHSpacer4 = SizedBox(width: 4);
const kHSpacer5 = SizedBox(width: 5);
const kHSpacer10 = SizedBox(width: 10);
const kHSpacer12 = SizedBox(width: 12);
const kHSpacer20 = SizedBox(width: 20);
const kHSpacer40 = SizedBox(width: 40);
const kVSpacer5 = SizedBox(height: 5);
const kVSpacer8 = SizedBox(height: 8);
const kVSpacer10 = SizedBox(height: 10);
const kVSpacer16 = SizedBox(height: 16);
const kVSpacer20 = SizedBox(height: 20);
const kVSpacer40 = SizedBox(height: 40);

// strings
const kAppTagline = "";
// const

// Headline style (e.g., for titles)
const TextStyle kHeadline = TextStyle(
  fontSize: 24.0,
  fontWeight: FontWeight.bold,
  color: Colors.black,
  letterSpacing: 0.15,
);

// Subtitle style (e.g., for secondary titles)
const TextStyle kSubtitle = TextStyle(
  fontSize: 18.0,
  fontWeight: FontWeight.w500,
  color: Colors.grey,
  letterSpacing: 0.1,
);

// Body text style (e.g., for paragraphs)
const TextStyle kBodyText = TextStyle(
  fontSize: 16.0,
  fontWeight: FontWeight.normal,
  color: Colors.black87,
  letterSpacing: 0.5,
);

// Caption style (e.g., for small text)
const TextStyle kCaption = TextStyle(
  fontSize: 12.0,
  fontWeight: FontWeight.normal,
  color: Colors.grey,
  letterSpacing: 0.4,
);

// Button text style
const TextStyle kButton = TextStyle(
  fontSize: 14.0,
  fontWeight: FontWeight.bold,
  color: Colors.white,
  letterSpacing: 1.25,
);

enum VehicleType {
  carJeepVan,
  motorcycle,
  scooter,
  rickshaw;

  @override
  String toString() {
    if (this == VehicleType.scooter) {
      return "S";
    } else if (this == VehicleType.motorcycle) {
      return "B";
    } else if (this == VehicleType.rickshaw) {
      return "R";
    } else {
      return "C";
    }
  }
}

enum DocumentType {
  ppSizePhoto,
  vehiclePhoto,
  licencePhoto,
  proofOfInsurancePhoto,
  bluebookPhoto,
}

enum ApiReturnType { success, failed }

enum RideStatus {
  Requested,
  Accepted,
  Rejected,
  InProgress,
  Completed,
  CancelledByCustomer,
  CancelledByDriver,
  NoShow,
}

extension RideStatusExtension on RideStatus {
  String toFormattedString() {
    switch (this) {
      case RideStatus.Requested:
        return 'Requested';
      case RideStatus.Accepted:
        return 'Accepted';
      case RideStatus.Rejected:
        return 'Rejected';
      case RideStatus.InProgress:
        return 'In Progress';
      case RideStatus.Completed:
        return 'Completed';
      case RideStatus.CancelledByCustomer:
        return 'Cancelled by Customer';
      case RideStatus.CancelledByDriver:
        return 'Cancelled by Driver';
      case RideStatus.NoShow:
        return 'No Show';
    }
  }
}

Future<String> getCityFromCoordinates(double latitude, double longitude) async {
  try {
    List<Placemark> placemarks = await placemarkFromCoordinates(latitude, longitude);
    if (placemarks.isNotEmpty) {
      return "${placemarks[0].street ?? "___"} ${placemarks[0].locality ?? '___'}";
    }
  } catch (e) {
    print("Error retrieving city: $e");
  }
  return 'Unknown City';
}
