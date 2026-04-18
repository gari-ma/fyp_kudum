
import 'package:riders_app/models/alert_notific_response_model.dart';
import 'package:riders_app/providers/base_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'alert_notification_provider.g.dart';
@riverpod
Future<List<AlertNotificationResponseModel>> fetchAlerts(FetchAlertsRef ref) async {
  final refr = ref.read(alertApiProvider);
  return refr.fetchAllAlerts();
}
