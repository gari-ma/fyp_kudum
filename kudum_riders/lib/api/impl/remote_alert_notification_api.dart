import 'dart:io';

import 'package:riders_app/api/alert_notification_api.dart';
import 'package:riders_app/api/config/dio.dart';
import 'package:riders_app/api/service_category_api.dart';
import 'package:riders_app/consts.dart';
import 'package:riders_app/models/alert_notific_response_model.dart';
import 'package:riders_app/models/service_category_model.dart';

class RemoteAlertNotificationApi implements AlertNotificationApi {
  @override
  Future<List<AlertNotificationResponseModel>> fetchAllAlerts() async {
    try {
          final response = await dio.get(
            kAlertEndpoint,
          );

          if (response.statusCode == HttpStatus.ok) {
            final List<dynamic> data = response.data as List<dynamic>;
            return data.map((item) {
              return AlertNotificationResponseModel.fromJson(item as Map<String, dynamic>);
            }).toList();
          }
          return [];
        } catch (e) {
          return [];
        }
  }

}
