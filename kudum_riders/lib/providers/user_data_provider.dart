import 'package:riders_app/models/user_model.dart';
import 'package:riders_app/providers/base_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'user_data_provider.g.dart';

@riverpod
Future<UserModel> fetchUserData(FetchUserDataRef ref) async {
  return ref.read(userApiProvider).getUserData();
}

// Build runner generate garesi yei code generate huncha
// final userDataProvider = FutureProvider<UserModel>((ref) async {
//     final userApi = ref.read(userApiProvider);
//     return  userApi.getUserData();
//   });  ref.read(fetchDiscountProvider(couponCodeController.text));
