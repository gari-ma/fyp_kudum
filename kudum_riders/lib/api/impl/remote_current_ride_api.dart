import 'dart:io';

import 'package:dio/dio.dart';
import 'package:google_maps_flutter_platform_interface/src/types/location.dart';
import 'package:riders_app/api/current_ride_api.dart';

import '../../consts.dart';
import '../../models/current_ride_model.dart';
import '../../models/data_from_current_ride_model.dart';
import '../config/dio.dart';

class RemoteCurrentRideApi implements CurrentRideApi {
  @override
  Future<Map<String, dynamic>> createRide(CurrentRideModel rideData) async {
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
      final response = await dio.get(kRideStatus);
      if (response.statusCode == HttpStatus.ok) {
        return DataFromCurrentRide.fromJson(response.data);
      } else
        throw Exception();
    } catch (e) {
      throw Exception();
    }
  }

  @override
  Future<List<LatLng>> getRidePath(int rideId) async {
    try {
      final response = await dio.get('/ride/${rideId}/path');
      if (response.statusCode == HttpStatus.ok) {
        var data = response.data as List<dynamic>;
        return data.map((d) => LatLng(d["latitude"], d["longitude"])).toList(); // No need for <LatLng>
      }
      throw Exception('Failed to load path data');
    } catch (e) {
      throw Exception('Error fetching path data: $e');
    }
  }

  @override
  Future<(double, double)> getCurrentRidePath(int id) async {
    final response = await dio.get("/ride/$id/path");

    if (response.statusCode == 200) {
      // Parsing the JSON response
      List<dynamic> data = response.data;

      if (data.isNotEmpty) {
        // Get the last item in the list
        final lastLocation = data.last;
        double latitude = lastLocation['latitude'];
        double longitude = lastLocation['longitude'];

        // Return the latitude and longitude as a tuple
        return (latitude, longitude);
      } else {
        throw Exception("No location data available");
      }
    } else {
      throw Exception("Failed to load ride path");
    }
  }

  @override
  Future<List<DataFromCurrentRide>> getPaymentRemainingRide() async {
    try {
      final response = await dio.get("/ride/pending");
      if (response.statusCode == HttpStatus.ok) {
        return (response.data as List).map((data) => DataFromCurrentRide.fromJson(data)).toList();
      } else {
        throw Exception();
      }
    } catch (e) {
      throw Exception();
    }
  }

  @override
  Future<List<DataFromCurrentRide>> getAllRidesOfRider({String? paymentStatus}) async {
    try {
      final queryParameters = {
        if (paymentStatus != null) 'paymentStatus': paymentStatus,
      };

      final response = await dio.get("/ride/rider", queryParameters: queryParameters);

      if (response.statusCode == HttpStatus.ok) {
        return (response.data as List).map((data) => DataFromCurrentRide.fromJson(data)).toList();
      }
      throw Exception();
    } catch (e) {
      throw Exception();
    }
  }
}
