class CurrentRideModel {
  final int id;
  final String from;
  final String to;
  final double price;
  final int driverId;
  final String status;
  final String paymentStatus;

  CurrentRideModel({
    required this.id,
    required this.from,
    required this.to,
    required this.price,
    required this.driverId,
    required this.status,
    required this.paymentStatus,
  });

  factory CurrentRideModel.fromJson(Map<String, dynamic> json) {
    return CurrentRideModel(
      id: json['id'],
      from: json['from'],
      to: json['to'],
      price: json['price'].toDouble(),
      driverId: json['driverId'],
      status: json['status'],
      paymentStatus: json['paymentStatus'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'from': from,
      'to': to,
      'price': price,
      'driverId': driverId,
      'status': status,
      'paymentStatus': paymentStatus,
    };
  }
}
