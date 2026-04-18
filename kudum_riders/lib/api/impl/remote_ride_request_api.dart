import 'dart:io';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:riders_app/api/ride_request_api.dart';
import '../../consts.dart';
import '../../models/data_to_driver.dart';
import '../config/dio.dart';

class RemoteRideRequestApi implements RideRequestApi {
  @override
  Future<String> requestDriver(DataToDriver data) async {
    try {
      // Sending the request to the API endpoint
      final response = await dio.post(
        kDriverRideRequestEndpoint,
        data: {
          "driverId": data.driverId,
          "from": data.from,
          "to": data.to,
          "price": data.price,
        },
      );

      if (response.statusCode == HttpStatus.created) {
        int rideId = response.data["rideId"];
        // rideId subscribed so now it will listen everytime if ride is accepted.
        FirebaseMessaging.instance.subscribeToTopic("${rideId}_ride");
        return "Ride request sent successfully";
      } else {
        return "Failed to send ride request. Status code: ${response.statusCode}";
      }
    } catch (e) {
      return "Ride request not valid: ${e.toString()}";
    }
  }
}
