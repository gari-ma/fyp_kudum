import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:riders_app/models/current_ride_model.dart';
import 'package:riders_app/models/data_from_current_ride_model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'base_providers.dart';

part 'current_ride_req_provider.g.dart';

@riverpod
Future<DataFromCurrentRide> getCurrentRide(GetCurrentRideRef ref, int rideId) async {
  final refr = ref.read(currentRideApiProvider);
  return refr.getRideById(rideId);
}

@riverpod
Future<DataFromCurrentRide> getUserCurrentRideInfo(GetUserCurrentRideInfoRef ref) async {
  final refr = ref.read(currentRideApiProvider);
  return await refr.getCurrentRide();
}

@riverpod
Future<List<DataFromCurrentRide>> getPaymentRemainingRide(GetPaymentRemainingRideRef ref) async {
  final refr = ref.read(currentRideApiProvider);
  return refr.getPaymentRemainingRide();
}

@riverpod
Future<List<DataFromCurrentRide>> getDriverRides(GetDriverRidesRef ref, {String? paymentStatus}) async {
  final refr = ref.read(currentRideApiProvider);
  return await refr.getAllRidesOfRider(paymentStatus: paymentStatus);
}
