class DiscountModel {
  final String discountAmount;
  final String discountType;
  final String code;
  final String validTill;

  DiscountModel({
    required this.discountAmount,
    required this.discountType,
    required this.code,
    required this.validTill,
  });

  // fromJson factory method
  factory DiscountModel.fromJson(Map<String, dynamic> json) {
    return DiscountModel(
      discountAmount: json['discountValue'] as String,
      discountType: json['discountType'] as String,
      code: json['code'] as String,
      validTill: json['endDate'] as String,
    );
  }
}
