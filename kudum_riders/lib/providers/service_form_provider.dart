import 'package:riders_app/models/form_structure_model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'base_providers.dart';

part 'service_form_provider.g.dart';

@riverpod
Future<List<FormStructureModel>> fetchFormServices(FetchFormServicesRef ref, int categoryId) async {
  final refr = ref.read(serviceFormApiProvider);
  return refr.getFormStructure(categoryId);
}
