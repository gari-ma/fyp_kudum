class ReviewModel {
  final String review;
  final int stars;
  final int rideId;
  final int driverId;
  final int customerId;

  ReviewModel({
    required this.review,
    required this.stars,
    required this.rideId,
    required this.driverId,
    required this.customerId,
  });

  factory ReviewModel.fromJson(Map<String, dynamic> json) {
    return ReviewModel(
      review: json['review'] as String,
      stars: json['stars'] as int,
      rideId: json['rideId'] as int,
      driverId: json['driverId'] as int,
      customerId: json['customerId'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'review': review,
      'stars': stars,
      'rideId': rideId,
      'driverId': driverId,
      'customerId': customerId,
    };
  }
}
