import 'package:riders_app/models/service_category_model.dart';
import 'package:riders_app/providers/base_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'service_category_provider.g.dart';

@riverpod
Future<List<CategoryModel>> fetchServices(FetchServicesRef ref) async {
  final refr = ref.read(serviceApiProvider);
  return refr.fetchAllServices();
}
