import 'dart:io';

import 'package:dio/dio.dart';
import 'package:riders_app/api/config/dio.dart';
import 'package:riders_app/api/config/exceptions.dart';
import 'package:riders_app/api/user_api.dart';
import 'package:riders_app/consts.dart';
import 'package:riders_app/models/user_model.dart';

class RemoteUserApi implements UserApi {
  @override
  Future<bool> updateUser(UserModel userData) async {
    try {
      var x = userData.toJson();
      final response = await dio.patch(kCustomerEndpoint, data: x);

      if (response.statusCode == HttpStatus.ok || response.statusCode == HttpStatus.noContent) {
        return true;
      } else {
        throw ApiException('Failed to update: ${response.statusMessage}');
      }
    } on DioException catch (e) {
      print("DioException: ${e.message}");
      if (e.response != null && e.response?.statusCode == HttpStatus.badRequest) {
        final List<String> messages = List<String>.from(e.response?.data['message']);

        print("Validation messages: $messages");
        throw ValidationException(messages);
      } else if (e.response != null) {
        throw ApiException('API error: ${e.response?.statusMessage}');
      } else {
        throw UnexpectedException('Unexpected error: ${e.message}');
      }
    }
  }

  @override
  Future<UserModel> getUserData() async {
    try {
      final response = await dio.get(
        kCustomerEndpoint,
      );

      //since api gives only one data . No Map needed.
      if (response.statusCode == HttpStatus.ok) {
        var x = UserModel.fromJson(response.data);
        return x;
      }
      throw ApiException("Something wrong ");
    } on Exception catch (e) {
      print(e);
      throw ApiException("Something wrong  ");
    }
  }
}
