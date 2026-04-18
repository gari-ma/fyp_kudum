import 'package:riders_app/models/data_to_driver.dart';

abstract class RideRequestApi {
  Future<String> requestDriver(DataToDriver data);
}
