import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:riders_app/consts.dart';

class DriverSelectionScreenModel {
  LatLng from;
  LatLng to;
  String price;
  VehicleType vehicleType;

  DriverSelectionScreenModel({
    required this.from,
    required this.to,
    required this.price,
    required this.vehicleType,
  });
}
