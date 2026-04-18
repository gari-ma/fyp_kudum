import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:riders_app/common/notifications.dart';
import 'package:riders_app/consts.dart';
import 'package:riders_app/providers/current_ride_req_provider.dart';
import 'package:riders_app/screens/payment/payment_status_screen.dart';

class PaymentWaiting extends ConsumerWidget {
  const PaymentWaiting({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final remainingPaymentRides = ref.watch(getPaymentRemainingRideProvider);
    return Container(
      width: double.maxFinite,
      margin: const EdgeInsets.symmetric(
        horizontal: 10.0,
        vertical: 14,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.white,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Padding(
                padding: const EdgeInsets.only(
                  left: 10.0,
                ),
                child: Text(
                  "Pending Payment",
                  textAlign: TextAlign.left,
                  style: kSubtitle.copyWith(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              IconButton(
                onPressed: () {
                  ref.invalidate(getPaymentRemainingRideProvider);
                },
                icon: const Icon(Icons.refresh),
              ),
            ],
          ),
          remainingPaymentRides.when(
            skipLoadingOnReload: false,
            data: (data) => Column(
              children: [
                if (data.isEmpty)
                  SizedBox(
                    height: 150,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          "assets/nodata.png",
                          height: 50,
                        ),
                        const Center(
                          child: Text("No pending payment found"),
                        ),
                      ],
                    ),
                  ),
                for (var item in data)
                  ListTile(
                    onTap: () {
                      // shows the money and also a "Paid" button, which needs to be accepted
                      context.push(PaymentStatusScreen.route, extra: item.id);
                    },
                    title: Text(item.driver.name),
                    subtitle: Text(item.paymentStatus),
                    leading: CircleAvatar(
                      backgroundImage: NetworkImage(item.driver.ppPhoto),
                    ),
                    trailing: const Icon(Icons.payment),
                  )
              ],
            ),
            loading: () => const Center(
              child: CircularProgressIndicator(),
            ),
            error: (error, stack) => Center(
              child: Text('Error: $error'),
            ),
          ),
        ],
      ),
    );
  }
}
