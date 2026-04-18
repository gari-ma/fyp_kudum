import 'dart:io';

import 'package:kudum_driver/api/review_api.dart';
import 'package:kudum_driver/models/review_model.dart';


import '../../consts.dart';
import '../config/dio.dart';

class RemoteReviewApi implements ReviewApi {
  @override
  Future<List<ReviewModel>> fetchAllReviews() async {
    try {
      final response = await dio.get(
        kReviewEndpoint,
      );

      if (response.statusCode == HttpStatus.ok) {
        final List<dynamic> data = response.data as List<dynamic>;
        return data.map((item) {
          return ReviewModel.fromJson(item as Map<String, dynamic>);
        }).toList();
      }
      return [];
    } catch (e) {
      return [];
    }
  }

}
