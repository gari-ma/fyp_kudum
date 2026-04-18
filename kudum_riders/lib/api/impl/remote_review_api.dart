import 'dart:io';

import 'package:dio/dio.dart';
import 'package:riders_app/api/review_api.dart';
import 'package:riders_app/consts.dart';
import 'package:riders_app/models/review_model.dart';

import '../config/dio.dart';
import '../config/exceptions.dart';

class RemoteReviewApi implements ReviewApi{
  @override
  Future<bool> submitReview(ReviewModel reviewModel)  async{

    try {
      var x = reviewModel.toJson();
      final response = await dio.patch(kReviewEndpoint, data: x);

      if (response.statusCode == HttpStatus.ok || response.statusCode == HttpStatus.noContent) {
        return true;
      } else {
        throw ApiException('Failed to update: ${response.statusMessage}');
      }
    } on DioException catch (e) {
      print("DioException: ${e.message}");
      if (e.response != null && e.response?.statusCode == HttpStatus.badRequest) {
        final List<String> messages = List<String>.from(e.response?.data['message']);

        print("Validation messages: $messages");
        throw ValidationException(messages);
      } else if (e.response != null) {
        throw ApiException('API error: ${e.response?.statusMessage}');
      } else {
        throw UnexpectedException('Unexpected error: ${e.message}');
      }
    }
  }
}