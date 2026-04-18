import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:riders_app/models/data_from_current_ride_model.dart';

import '../consts.dart';
import '../models/current_ride_model.dart';

abstract class CurrentRideApi {
  Future<Map<String, dynamic>> createRide(CurrentRideModel rideData);
  Future<List<Map<String, dynamic>>> getAllRides();
  Future<DataFromCurrentRide> getRideById(int rideId);
  Future<List<LatLng>> getRidePath(int rideId);
  Future<Map<String, dynamic>> updateRideStatus(int rideId, RideStatus status, {String? cancellationReason});
  Future<Map<String, dynamic>> cancelRide(int rideId, String reason);
  Future<Map<String, dynamic>> updateRidePath(int rideId, List<Map<String, dynamic>> ridePath);
  Future<Map<String, dynamic>> updatePaymentStatus(int rideId, String paymentStatus);
  Future<void> deleteRide(int rideId);
  Future<DataFromCurrentRide> getCurrentRide();
  Future<(double, double)> getCurrentRidePath(int id);
  Future<List<DataFromCurrentRide>> getPaymentRemainingRide();
  Future<List<DataFromCurrentRide>> getAllRidesOfRider({String? paymentStatus});
}
