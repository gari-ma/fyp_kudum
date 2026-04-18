import 'package:riders_app/providers/base_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../models/discount_model.dart';

part 'discount_provider.g.dart';

@riverpod
Future<DiscountModel> fetchDiscount(FetchDiscountRef ref, String couponCode) async {
  final refr = ref.read(discountApiProvider);
  return refr.fetchDiscount(couponCode);
}

@riverpod
Future<List<DiscountModel>> getAllPublicDiscounts(GetAllPublicDiscountsRef ref) async {
  final refr = ref.read(discountApiProvider);
  return refr.getAllPublicCoupons();
}
