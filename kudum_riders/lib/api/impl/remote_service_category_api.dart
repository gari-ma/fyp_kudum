import 'dart:io';

import 'package:riders_app/api/config/dio.dart';
import 'package:riders_app/api/service_category_api.dart';
import 'package:riders_app/consts.dart';
import 'package:riders_app/models/service_category_model.dart';

class RemoteServiceCategoryApi implements ServiceCategoryApi {
  @override
  Future<List<CategoryModel>> fetchAllServices() async {
    try {
      final response = await dio.get(
        kCategoriesEndpoint,
      );

      if (response.statusCode == HttpStatus.ok) {
        final List<dynamic> data = response.data as List<dynamic>;
        return data.map((item) {
          return CategoryModel.fromJson(item as Map<String, dynamic>);
        }).toList();
      }

      return [];
    } catch (e) {
      return [];
    }
  }
}
