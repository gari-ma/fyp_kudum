import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kudum_driver/models/review_model.dart';
import 'package:kudum_driver/providers/review_api_provider.dart';

class ReviewsTab extends ConsumerStatefulWidget {
  const ReviewsTab({super.key});

  @override
  ConsumerState<ReviewsTab> createState() => _ReviewsTabState();
}

class _ReviewsTabState extends ConsumerState<ReviewsTab> {
  @override
  Widget build(BuildContext context) {
    final fetchReviews = ref.watch(fetchReviewsProvider);

    return fetchReviews.when(
      data: (reviews) {
        if (reviews.isEmpty) {
          return const Center(
            child: Text(
              "No reviews available",
              style: TextStyle(fontSize: 16, color: Colors.black54),
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: reviews.length,
          itemBuilder: (context, index) {
            final review = reviews[index];

            return Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 3,
              margin: const EdgeInsets.symmetric(vertical: 8),
              child: ListTile(
                contentPadding: const EdgeInsets.all(16),
                leading: CircleAvatar(
                  radius: 24,
                  backgroundColor: Colors.blue.withOpacity(0.2),
                  child: const Icon(
                    Icons.person,
                    color: Colors.blue,
                    size: 28,
                  ),
                ),
                title: Text(
                  'Anonymous'
                      ,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: Colors.black87,
                  ),
                ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 4),
                    Text(
                      '${review.review}',
                      style: const TextStyle(
                        fontSize: 18,
                        color: Colors.black54,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: List.generate(5, (starIndex) {
                        if (review.stars > starIndex) {
                          return const Icon(Icons.star, color: Colors.amber, size: 16);
                        } else {
                          return const Icon(Icons.star_border, color: Colors.grey, size: 16);
                        }
                      }),
                    ),
                  ],
                ),
                trailing: const Icon(
                  Icons.arrow_forward_ios,
                  color: Colors.grey,
                  size: 16,
                ),
                onTap: () {
                  // View review details
                },
              ),
            );
          },
        );
      },
      loading: () => const Center(
        child: CircularProgressIndicator(),
      ),
      error: (error, stackTrace) => Center(
        child: Text(
          "Failed to load reviews: $error",
          style: const TextStyle(color: Colors.red),
        ),
      ),
    );
  }
}
