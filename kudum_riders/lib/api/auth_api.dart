import 'package:riders_app/models/sign_up_request.dart';

abstract class AuthApi {
  Future<bool> signUp(SignUpRequestModel data);
  Future<bool> logIn(String email, String password);
  Future<bool> checkAccessToken(String accessToken);
  Future<String?> revokeToken(String refreshToken);
}
