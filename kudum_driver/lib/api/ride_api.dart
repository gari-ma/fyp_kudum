import 'package:kudum_driver/consts.dart';
import 'package:kudum_driver/models/ride_model.dart';

import '../models/data_from_current_ride.dart';

abstract class RideApi {
  Future<Map<String, dynamic>> createRide(RideModel rideData);
  Future<List<Map<String, dynamic>>> getAllRides();
  Future<DataFromCurrentRide> getRideById(int rideId);
  Future<Map<String, dynamic>> updateRideStatus(int rideId, RideStatus status, {String? cancellationReason});
  Future<Map<String, dynamic>> cancelRide(int rideId, String reason);
  Future<Map<String, dynamic>> updateRidePath(int rideId, List<Map<String, dynamic>> ridePath);
  Future<Map<String, dynamic>> updatePaymentStatus(int rideId, String paymentStatus);
  Future<void> deleteRide(int rideId);
  Future<DataFromCurrentRide> getCurrentRide();
  Future<List<DataFromCurrentRide>> getAllRidesOfDriver({String? paymentStatus});
}
