import 'package:riders_app/models/user_model.dart';

abstract class UserApi {
  Future<bool> updateUser(UserModel userData);
  Future<UserModel> getUserData();
}
