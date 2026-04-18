import 'dart:io';

import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:riders_app/api/config/dio.dart';
import 'package:riders_app/api/driver_api.dart';
import 'package:riders_app/consts.dart';
import 'package:riders_app/models/driver_model.dart';
import 'package:riders_app/models/service_category_model.dart';

class RemoteDriverApi implements DriverApi {
  @override
  Future<List<DriverModel>> fetchNearestDrivers(double latitude, double longitude, VehicleType vehicleType) async {
    try {
      final response = await dio.get("$kDriverEndpoint/$latitude/$longitude/${vehicleType.toString()}");

      if (response.statusCode == HttpStatus.ok) {
        final List<dynamic> data = response.data as List<dynamic>;
        return data.map((item) {
          return DriverModel.fromJson(item as Map<String, dynamic>);
        }).toList();
      }

      return [];
    } catch (e) {
      print(e);

      return [];
    }
  }
}
