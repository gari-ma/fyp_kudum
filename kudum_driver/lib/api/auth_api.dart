import 'package:kudum_driver/screens/signup/model/form_data.dart';

abstract class AuthApi {
  Future<bool> signUp(RegisterFormData data);
  Future<bool> logIn(String email, String password);
  Future<bool> checkAccessToken(String accessToken);
  Future<String?> revokeToken(String refreshToken);
}
