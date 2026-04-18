import 'package:pigeon/pigeon.dart';

class LocationData {
  double latitude;
  double longitude;

  LocationData(this.latitude, this.longitude);
}

@HostApi()
abstract class LocationService {
  void startLocationUpdates(String rideId);
  void stopLocationUpdates();
}

@FlutterApi()
abstract class LocationUpdateListener {
  void onLocationUpdate(LocationData data);
}
