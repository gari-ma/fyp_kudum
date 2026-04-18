import 'package:dio/dio.dart';
import 'package:kudum_driver/api/auth_api.dart';
import 'package:kudum_driver/api/impl/remote_auth_api.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthInterceptor extends Interceptor {
  List<String> ignorePath = ["/auth/refresh-token"];

  @override
  Future<void> onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    SharedPreferences prefshelper = await SharedPreferences.getInstance();

    String accessToken = prefshelper.getString("access_token") ?? "";
    if (accessToken.isNotEmpty) {
      options.headers["Authorization"] = "Bearer $accessToken";
    }

    super.onRequest(options, handler);
  }

  @override
  Future<void> onError(DioException err, ErrorInterceptorHandler handler) async {
    AuthApi authApi = RemoteAuthApi();
    SharedPreferences prefshelper = await SharedPreferences.getInstance();

    if (err.response?.statusCode == 401 && !ignorePath.contains(err.requestOptions.path)) {
      try {
        String refreshToken = prefshelper.getString("refresh_token") ?? "";
        var newAccessToken = await authApi.revokeToken(refreshToken);
        await prefshelper.setString("access_token", newAccessToken ?? "");

        final opts = err.requestOptions;
        opts.headers["Authorization"] = "Bearer $newAccessToken";
        try {
          final response = await Dio().fetch(opts);
          return handler.resolve(response);
        } catch (e) {
          return handler.reject(err);
        }
      } catch (e) {
        super.onError(err, handler);
      }
    }
    super.onError(err, handler);
  }
}
