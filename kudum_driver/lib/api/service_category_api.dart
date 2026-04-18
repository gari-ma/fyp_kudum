import 'package:kudum_driver/models/service_category_model.dart';

abstract class ServiceCategoryApi {
  Future<List<ServiceCategoryModel>> fetchAllServices();
}
