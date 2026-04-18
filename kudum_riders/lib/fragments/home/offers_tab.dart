import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riders_app/consts.dart';
import 'package:riders_app/models/discount_model.dart';
import 'package:riders_app/providers/discount_provider.dart';
import 'package:flutter/services.dart';
import 'package:riders_app/utils/extensions.dart';
import 'package:scratcher/scratcher.dart'; // For Clipboard functionality

class OffersTab extends ConsumerWidget {
  const OffersTab({super.key});

  String formattedDiscount(String discountAmount, String discountType) {
    return discountType.toLowerCase() == "fixed"
        ? "Nrs. $discountAmount"
        : "$discountAmount%";
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ref.watch(getAllPublicDiscountsProvider).when(
          data: (List<DiscountModel> data) => data.isEmpty
              ? SizedBox(
                  height: double.maxFinite,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        "assets/nodata.png",
                        height: 100,
                      ),
                      const Center(
                        child: Text("No coupons found"),
                      ),
                    ],
                  ),
                )
              : ListView.builder(
                  itemCount: data.length,
                  itemBuilder: (context, index) {
                    return VoucherCard(
                      // replace with your actual logo URL
                      discountAmount: formattedDiscount(
                          data[index].discountAmount, data[index].discountType),
                      couponCode: data[index].code,
                      validUntil: data[index].validTill,
                    );
                  },
                ),
          error: (a, b) => const Text("Error"),
          loading: () => const Center(child: CircularProgressIndicator()),
        );
  }
}

class VoucherCard extends StatelessWidget {
  final String discountAmount;
  final String couponCode;
  final String validUntil;

  const VoucherCard({
    super.key,
    required this.discountAmount,
    required this.couponCode,
    required this.validUntil,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(8.0),
      padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 20.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(4.0),
        border: Border.all(
          color: kPrimaryColor,
          width: 0.5,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Image.asset(
            kAssetOfferImage,
            height: 40,
            width: 40,
          ),

          // Dashed line divider
          Container(
            height: 80,
            width: 1,
            margin: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: List.generate(
                10,
                (index) => Container(
                  height: 4,
                  width: 1,
                  color: Colors.grey,
                ),
              ),
            ),
          ),

          // Text section
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Scratcher(
                color: Colors.grey.withAlpha(245),
                child: Row(
                  children: [
                    SizedBox(
                      width: 200,
                      child: Text(
                        couponCode,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    IconButton(
                        onPressed: () {
                          Clipboard.setData(ClipboardData(text: couponCode));
                          context.showSnackBar("Coupon Copied");
                        },
                        icon: const Icon(Icons.copy))
                  ],
                ),
              ),
              const SizedBox(height: 4),
              Text(
                "$discountAmount OFF",
                style: const TextStyle(
                  fontSize: 16,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Valid until $validUntil',
                style: const TextStyle(
                  fontSize: 12,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
