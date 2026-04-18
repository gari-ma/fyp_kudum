import 'dart:io';

import 'package:dio/dio.dart';
import 'package:riders_app/api/auth_api.dart';
import 'package:riders_app/api/config/dio.dart';
import 'package:riders_app/consts.dart';
import 'package:riders_app/models/sign_up_request.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../config/exceptions.dart';

class RemoteAuthApi implements AuthApi {
  @override
  Future<bool> signUp(SignUpRequestModel data) async {
    try {
      final response = await dio.post(
        kRegisterEndpoint,
        data: data.toJson(),
      );

      if (response.statusCode == HttpStatus.created) {
        return true;
      } else {
        throw ApiException('Failed to register: ${response.statusMessage}');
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
  Future<bool> logIn(String email, String password) async {
    try {
      final response = await dio.post(
        kLoginEndpoint,
        data: {
          "email": email,
          "password": password,
        },
      );

      if (response.statusCode == HttpStatus.ok) {
        return _saveTokens(response.data["access_token"], response.data["refresh_token"], response.data["uid"]);
      } else {
        throw ApiException('Failed to login: ${response.statusMessage}');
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

  Future<bool> _saveTokens(String accessToken, String refreshToken, int uid) async {
    final SharedPreferences _prefs = await SharedPreferences.getInstance();
    await _prefs.setString("access_token", accessToken);
    await _prefs.setString("refresh_token", refreshToken);
    await _prefs.setInt("uid", uid);
    return true;
  }

  @override
  Future<bool> checkAccessToken(String accessToken) async {
    try {
      final response = await dio.get(kCheckAccessTokenEndpoint, options: Options(headers: {"Authorization": "Bearer $accessToken"}));
      if (response.statusCode == HttpStatus.ok) {
        return true;
      }

      return false;
    } catch (e) {
      return false;
    }
  }

  @override
  Future<String?> revokeToken(String refreshToken) async {
    try {
      final response = await dio.post(kRevokeTokenEndpoint, data: {"refresh_token": refreshToken});

      if (response.statusCode == HttpStatus.created) {
        return response.data["access_token"];
      } else {
        return null;
      }
    } catch (e) {
      return null;
    }
  }
}
