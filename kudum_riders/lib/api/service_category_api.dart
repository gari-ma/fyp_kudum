import 'package:riders_app/models/service_category_model.dart';

abstract class ServiceCategoryApi {
  Future<List<CategoryModel>> fetchAllServices();
}
