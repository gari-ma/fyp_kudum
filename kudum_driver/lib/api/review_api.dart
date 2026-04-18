

import 'package:kudum_driver/models/review_model.dart';

abstract class ReviewApi {
  Future<List<ReviewModel>> fetchAllReviews();
}
