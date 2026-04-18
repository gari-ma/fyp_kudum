// /*
// The map contains:
// "cancellationReason" -> ""
// "rideId" -> "136"
// "title" -> "Ride Completed"
// "status" -> "Completed"
// */
// import 'dart:math';
//
// import 'package:esewa_flutter_sdk/esewa_config.dart';
// import 'package:esewa_flutter_sdk/esewa_flutter_sdk.dart';
// import 'package:esewa_flutter_sdk/esewa_payment.dart';
//
// void paymentIntent(Map<String, dynamic> data) {
//   print(data);
//   // Direct the user to the payment process screen where he will start the payment
//   EsewaFlutterSdk.initPayment(
//     esewaConfig: EsewaConfig(
//       clientId: "JB0BBQ4aD0UqIThFJwAKBgAXEUkEGQUBBAwdOgABHD4DChwUAB0R",
//       secretId: "BhwIWQQADhIYSxILExMcAgFXFhcOBwAKBgAXEQ==",
//       environment: Environment.test,
//     ),
//     esewaPayment: EsewaPayment(
//       productId: data["rideId"],
//       productName: "RIDE ${data["rideId"]}",
//       productPrice: "500", // TODO need to fetch again from the server for security
//     ),
//     onPaymentSuccess: (pay) {
//       // TODO check validity
//       EsewaFlutterSdk.showToast("Payment success");
//     },
//     onPaymentFailure: () {
//       EsewaFlutterSdk.showToast("Payment failed");
//     },
//     onPaymentCancellation: () {
//       EsewaFlutterSdk.showToast("Payment error");
//     },
//   );
// }
