import 'dart:io';
import 'package:riders_app/api/forget_pw_api.dart';
import '../../consts.dart';
import '../config/dio.dart';

class RemoteForgetPwApi implements ForgetPwApi {
  @override
  Future<String> getRecoveryPw(String email) async {
    try {
      final response = await dio.post(
        kForgetPwEndpoint,
        data: {
          "email": email,
        },
      );

      if (response.statusCode == HttpStatus.created) {
        return "Recovery email sent successfully";
      } else {
        return ("Failed to send recovery email. Status code: ${response.statusCode}");
      }
    } catch (e) {
      return ("Error occurred: ${e.toString()}");
    }
  }
}
