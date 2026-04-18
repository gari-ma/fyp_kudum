import 'package:riders_app/models/discount_model.dart';

abstract class DiscountApi {
  Future<DiscountModel> fetchDiscount(String couponCode);
  Future<List<DiscountModel>> getAllPublicCoupons();
}
