import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:kudum_driver/api/ride_api.dart';
import 'package:kudum_driver/consts.dart';
import 'package:kudum_driver/models/ride_model.dart';

import '../../models/data_from_current_ride.dart';
import '../config/dio.dart';

class RemoteRideApi implements RideApi {
  @override
  Future<Map<String, dynamic>> createRide(RideModel rideData) async {
    try {
      Response response = await dio.post('/ride', data: rideData.toJson());
      return response.data;
    } catch (e) {
      throw Exception('Failed to create ride: $e');
    }
  }

  @override
  Future<List<Map<String, dynamic>>> getAllRides() async {
    try {
      Response response = await dio.get('/ride');
      return List<Map<String, dynamic>>.from(response.data);
    } catch (e) {
      throw Exception('Failed to fetch rides: $e');
    }
  }

  @override
  Future<DataFromCurrentRide> getRideById(int rideId) async {
    try {
      Response response = await dio.get('/ride/$rideId');
      return DataFromCurrentRide.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to fetch ride by ID: $e');
    }
  }

  @override
  Future<Map<String, dynamic>> updateRideStatus(int rideId, RideStatus status, {String? cancellationReason}) async {
    try {
      Response response = await dio.patch('/ride/$rideId/status', data: {'status': status.toFormattedString(), 'cancellationReason': cancellationReason});
      return response.data;
    } catch (e) {
      print(e);
      throw Exception('Failed to update ride status: $e');
    }
  }

  @override
  Future<Map<String, dynamic>> cancelRide(int rideId, String reason) async {
    try {
      Response response = await dio.patch('/ride/$rideId/cancel', data: {'reason': reason});
      return response.data;
    } catch (e) {
      throw Exception('Failed to cancel ride: $e');
    }
  }

  @override
  Future<Map<String, dynamic>> updateRidePath(int rideId, List<Map<String, dynamic>> ridePath) async {
    try {
      Response response = await dio.patch('/ride/$rideId/ride-path', data: {'ridePath': ridePath});
      return response.data;
    } catch (e) {
      throw Exception('Failed to update ride path: $e');
    }
  }

  @override
  Future<Map<String, dynamic>> updatePaymentStatus(int rideId, String paymentStatus) async {
    try {
      Response response = await dio.patch('/ride/$rideId/payment-status', data: {'paymentStatus': paymentStatus});
      return response.data;
    } catch (e) {
      throw Exception('Failed to update payment status: $e');
    }
  }

  @override
  Future<void> deleteRide(int rideId) async {
    try {
      await dio.delete('/ride/$rideId');
    } catch (e) {
      throw Exception('Failed to delete ride: $e');
    }
  }

  @override
  Future<DataFromCurrentRide> getCurrentRide() async {
    try {
      final response = await dio.get("/ride");
      if (response.statusCode == HttpStatus.ok) {
        return DataFromCurrentRide.fromJson(response.data);
      }
      throw Exception();
    } catch (e) {
      throw Exception();
    }
  }

  @override
  Future<List<DataFromCurrentRide>> getAllRidesOfDriver({String? paymentStatus}) async {
    try {
      final queryParameters = {
        if (paymentStatus != null) 'paymentStatus': paymentStatus,
      };

      final response = await dio.get("/ride/driver", queryParameters: queryParameters);

      if (response.statusCode == HttpStatus.ok) {
        return (response.data as List).map((data) => DataFromCurrentRide.fromJson(data)).toList();
      }
      throw Exception();
    } catch (e) {
      throw Exception();
    }
  }
}
