import 'dart:io';

import 'package:riders_app/models/form_structure_model.dart';

import '../../consts.dart';
import '../config/dio.dart';
import '../services_forms_api.dart';

class RemoteServicesFormsApi implements ServicesFormsApi {
  @override
  Future<List<FormStructureModel>> getFormStructure(int categoryId) async {
    try {
      final response = await dio.get("$kFormForService/$categoryId");
      if (response.statusCode == HttpStatus.ok) {
        final List<dynamic> data = response.data as List<dynamic>;
        return data.map((item) {
          return FormStructureModel.fromJson(item as Map<String, dynamic>);
        }).toList();
      }
    } catch (e) {
      return [];
    }
    return [];
  }

  @override
  Future<bool> submitForm(int catId, List<String> responses) async {
    try {
      final response = await dio.post(kFormResponseEndpoint, data: {
        "categoryId": catId,
        "formResponse": responses,
      });
      return response.statusCode == HttpStatus.created;
    } catch (e) {
      rethrow;
    }
  }
}
