import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:riders_app/consts.dart';
import 'package:riders_app/fragments/home/widgets/service_button.dart';
import 'package:riders_app/models/service_category_model.dart';
import 'package:riders_app/providers/service_category_provider.dart';
import 'package:riders_app/screens/other_service/other_service_screen.dart';
import 'package:riders_app/utils/extensions.dart';
import 'package:shimmer/shimmer.dart'; // Import the shimmer package

final isExpandedProvider = StateProvider<bool>((ref) => false);

class ServiceCategoryGrid extends ConsumerWidget {
  const ServiceCategoryGrid({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AsyncValue<List<CategoryModel>> serviceCategories = ref.watch(fetchServicesProvider);
    final isExpanded = ref.watch(isExpandedProvider);

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 0.0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.white,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(
              left: 10.0,
              right: 14.0,
              bottom: 14.0,
              top: 8,
            ),
            child: Text(
              "On-Demand Service",
              textAlign: TextAlign.left,
              style: kSubtitle.copyWith(
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          serviceCategories.when(
            data: (services) {
              final servicesToShow = isExpanded ? services : services.take(7).toList();

              return Wrap(
                spacing: 16.0, // Space between items horizontally
                runSpacing: 16.0, // Space between rows (vertically)
                children: [
                  for (var service in servicesToShow)
                    SizedBox(
                      width: (context.width - 64) / 4,
                      child: OtherServiceButton(
                        backgroundColor: kPrimaryColor.withOpacity(0.1),
                        onTap: () {
                          context.push(
                            OtherServiceScreen.route,
                            extra: service,
                          );
                        },
                        title: service.name,
                        iconUrl: service.icon,
                      ),
                    ),
                  SizedBox(
                    width: (context.width - 64) / 4,
                    child: OtherServiceButton(
                      backgroundColor: kPrimaryColor.withOpacity(0.1),
                      onTap: () {
                        // Toggle isExpanded state
                        ref.read(isExpandedProvider.notifier).state = !isExpanded;
                      },
                      title: isExpanded ? "See Less" : "See More",
                      iconUrl: isExpanded
                          ? 'assets/more.png'
                          : 'assets/more.png',
                    ),
                  ),
                ],
              );
            },
            loading: () => _buildShimmer(), // Replace CircularProgressIndicator with shimmer
            error: (error, stack) => Center(
              child: Text('Error: $error'),
            ),
          ),
        ],
      ),
    );
  }

  // Method to build the shimmer effect
  Widget _buildShimmer() {
    return Builder(builder: (context) {
      return Wrap(
        spacing: 16.0, // Space between items horizontally
        runSpacing: 16.0, // Space between rows (vertically)
        children: List.generate(
          8,
              (index) => SizedBox(
            width: (context.width - 64) / 4,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Shimmer.fromColors(
                  baseColor: kPrimaryColor.withOpacity(0.1),
                  highlightColor: kPrimaryColor.withOpacity(0.5),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.grey,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    padding: const EdgeInsets.all(10),
                    child: Image.asset(
                      "assets/transparent.png",
                      width: 40,
                      height: 40,
                    ),
                  ),
                ),
                const SizedBox(height: 8), // Space between icon and text
                const Text(
                  "",
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    });
  }
}
