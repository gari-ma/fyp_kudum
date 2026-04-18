import 'package:kudum_driver/models/driver_model.dart';
import 'package:kudum_driver/models/user_model.dart';
import 'package:kudum_driver/models/vehicle_model.dart';

abstract class UserApi {
  Future<bool> updateUser(UserModel userData);
  Future<Driver> getUserInfo();
  Future<Vehicle> getVehicleInfo(int driverId);
  Future<bool> toggleOnlineStatus(bool status);
}
