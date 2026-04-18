import 'package:kudum_driver/models/review_model.dart';
import 'package:kudum_driver/providers/base_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'review_api_provider.g.dart';
@riverpod
Future<List<ReviewModel>> fetchReviews(FetchReviewsRef ref) async {
  final refr = ref.read(reviewApiProvider);
  return refr.fetchAllReviews();
}

