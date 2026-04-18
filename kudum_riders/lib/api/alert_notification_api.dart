
import '../models/alert_notific_response_model.dart';

abstract class AlertNotificationApi {
  Future<List<AlertNotificationResponseModel>> fetchAllAlerts();
}
