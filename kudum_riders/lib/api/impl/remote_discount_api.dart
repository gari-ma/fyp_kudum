import 'dart:io';

import 'package:riders_app/models/discount_model.dart';

import '../../consts.dart';
import '../config/dio.dart';
import '../discount_api.dart';

class RemoteDiscountApi implements DiscountApi {
  @override
  Future<DiscountModel> fetchDiscount(String couponCode) async {
    try {
      final response = await dio.post(kDiscountEndpoint, data: {"couponCode": couponCode});

      if (response.statusCode == HttpStatus.ok) {
        final data = response.data["data"];

        return DiscountModel.fromJson(data);
      }
      throw Exception("Coupon Code not valid!!");
    } catch (e) {
      throw Exception("Coupon Code not valid!!");
    }
  }

  @override
  Future<List<DiscountModel>> getAllPublicCoupons() async {
    try {
      final response = await dio.get("/discount");
      if (response.statusCode == HttpStatus.ok) {
        final List<dynamic> data = response.data as List<dynamic>;
        return data.map((item) {
          return DiscountModel.fromJson(item as Map<String, dynamic>);
        }).toList();
      }
    } catch (e) {
      return [];
    }
    return [];
  }
}
