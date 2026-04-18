import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kudum_driver/models/driver_model.dart';
import 'package:kudum_driver/models/vehicle_model.dart';
import 'package:kudum_driver/providers/base_providers.dart';

final userAndVehicleInfoProvider = FutureProvider.autoDispose((ref) async {
  var userAuth = ref.read(userApiProvider);

  final userInfo = await userAuth.getUserInfo();
  final vehicleInfo = await userAuth.getVehicleInfo(userInfo.id);


  return (userInfo, vehicleInfo);
});

