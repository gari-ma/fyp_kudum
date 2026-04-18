import 'package:google_maps_flutter/google_maps_flutter.dart';

class DataToDriver {
  int driverId;
  late String from;
  late String to;
  late double price;

  DataToDriver({
    required this.driverId,
    required LatLng from,
    required LatLng to,
    required String price,
  }) {
    this.from = "${from.latitude},${from.longitude}";
    this.to = "${to.latitude},${to.longitude}";
    this.price = double.parse(price);
  }

  factory DataToDriver.fromJson(Map<String, dynamic> json) {
    return DataToDriver(
      driverId: json['driverId'],
      from: json['from'],
      to: json['to'],
      price: json['price'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'driverId': driverId,
      'from': from,
      'to': to,
      'price': price,
    };
  }
}
