import 'package:kudum_driver/api/config/dio.dart';
import 'package:kudum_driver/consts.dart';
import 'package:kudum_driver/main.dart';

import '../pigeons/location_service.dart';

class DriverLocationUpdateForNonRideListener2
    implements LocationUpdateListener {
  int i = 0;

  DriverLocationUpdateForNonRideListener2();

  @override
  void onLocationUpdate(LocationData data) async {

    if (SEND_LOCATION_TO_RIDE) {
      messageWs.sendDriverLocation(SEND_LOCATION_TO_RIDE_ID!, data.latitude, data.longitude);
      return;
    }
    if (i == 0) {
        // profile
        await dio.patch("/driver/location/${data.latitude}/${data.longitude}");
    }
    i++;
    if (i >= 5) {
      i = 0;
    }
  }
}
