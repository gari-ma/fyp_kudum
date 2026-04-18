import 'dart:io';

import 'package:dio/dio.dart';
import 'package:kudum_driver/api/config/dio.dart';
import 'package:kudum_driver/api/config/exceptions.dart';
import 'package:kudum_driver/api/user_api.dart';
import 'package:kudum_driver/consts.dart';
import 'package:kudum_driver/models/user_model.dart';
import 'package:kudum_driver/models/vehicle_model.dart';

import '../../models/driver_model.dart';

class RemoteUserApi implements UserApi {
  @override
  Future<bool> updateUser(UserModel userData) async {
    try {
      final response = await dio.patch(
        patchCustomerEndpoint,
        data: userData.toJson(),
      );

      if (response.statusCode == HttpStatus.ok) {
        return true;
      } else {
        throw ApiException('Failed to update: ${response.statusMessage}');
      }
    } on DioException catch (e) {
      if (e.response != null && e.response?.statusCode == HttpStatus.badRequest) {
        final List<String> messages = List<String>.from(e.response?.data['message']);
        throw ValidationException(messages);
      } else if (e.response != null) {
        throw ApiException('API error: ${e.response?.statusMessage}');
      } else {
        throw UnexpectedException('Unexpected error: ${e.message}');
      }
    }
  }

  @override
  Future<Driver> getUserInfo() async {
    try {
      var response = await dio.get("/driver");
      if (response.statusCode == HttpStatus.ok) {
        return Driver.fromJson(response.data);
      } else {
        throw Exception("Error fetching data from server");
      }
    } catch (e) {
      throw Exception("Error fetching data from server");
    }
  }

  @override
  Future<Vehicle> getVehicleInfo(int driverId) async {
    try {
      var response = await dio.get("/vehicle/driver/$driverId}");
      if (response.statusCode == HttpStatus.ok) {
        return Vehicle.fromJson(response.data);
      } else {
        throw Exception("Error fetching data from server");
      }
    } catch (e) {
      throw Exception("Error fetching data from server");
    }
  }

  @override
  Future<bool> toggleOnlineStatus(bool status) async {
    try {
      print(status);
      var response = await dio.patch("/driver/toggle/$status");
      if (response.statusCode == HttpStatus.ok) {
        return true;
      } else {
        throw Exception("Error fetching data from server");
      }
    } catch (e) {
      throw Exception("Error fetching data from server");
    }
  }
}
