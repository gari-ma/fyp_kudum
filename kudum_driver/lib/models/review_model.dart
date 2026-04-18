class ReviewModel {
  final String review;
  final int stars;
  final int id;


  ReviewModel({
    required this.review,
    required this.stars,
    required this.id,

  });

  factory ReviewModel.fromJson(Map<String, dynamic> json) {
    return ReviewModel(
      review: json['review'] as String,
      stars: json['stars'] as int,
      id: json['id'] as int,

    );
  }

}
