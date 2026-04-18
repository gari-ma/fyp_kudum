import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:riders_app/consts.dart';

import '../models/driver_model.dart';

abstract class DriverApi {
  Future<List<DriverModel>> fetchNearestDrivers(double latitude, double longitude, VehicleType vehicleType);
}
