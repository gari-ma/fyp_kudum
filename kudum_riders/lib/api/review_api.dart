import 'package:riders_app/models/review_model.dart';

abstract class ReviewApi {

  Future<bool> submitReview(ReviewModel reviewModel);
}