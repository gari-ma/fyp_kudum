import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:riders_app/consts.dart';
import 'package:riders_app/models/driver_model.dart';
import 'package:riders_app/providers/base_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'nearest_driver_provider.g.dart';

@riverpod
Future<List<DriverModel>> fetchNearestDriver(FetchNearestDriverRef ref, LatLng location, VehicleType vehicleType) async {
  final refr = ref.read(driverApiProvider);
  // todo need to send the rider current location
  return refr.fetchNearestDrivers(location.latitude, location.longitude, vehicleType);
}

// return refr.fetchNearestDrivers(location.latitude, location.longitude);
