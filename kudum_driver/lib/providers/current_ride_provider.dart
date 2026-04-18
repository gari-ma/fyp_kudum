import 'package:kudum_driver/providers/base_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../models/data_from_current_ride.dart';

part 'current_ride_provider.g.dart';

@riverpod
Future<DataFromCurrentRide> getUserCurrentRideInfo(GetUserCurrentRideInfoRef ref) async {
  final refr = ref.read(rideApiProvider);
  return await refr.getCurrentRide();
}

@riverpod
Future<DataFromCurrentRide> getCurrentRide(GetCurrentRideRef ref, int rideId) async {
  final refr = ref.read(rideApiProvider);
  return await refr.getRideById(rideId);
}

@riverpod
Future<List<DataFromCurrentRide>> getDriverRides(GetDriverRidesRef ref, {String? paymentStatus}) async {
  final refr = ref.read(rideApiProvider);
  return await refr.getAllRidesOfDriver(paymentStatus: paymentStatus);
}
