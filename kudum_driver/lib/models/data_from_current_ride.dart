class DataFromCurrentRide {
  final int id;
  final String fromLatitude;
  final String fromLongitude;
  final String toLatitude;
  final String toLongitude;
  final String price;
  final DateTime rideTimestamp;
  final String status;
  final String estimatedDistance;
  final int estimatedDuration;
  final double? actualDistance;
  final int? actualDuration;
  final String paymentStatus;
  final String? paymentMethod;
  final int? rating;
  final String? review;
  final String? cancellationReason;
  final String? driverArrivalTime;
  final Customer customer;

  DataFromCurrentRide({
    required this.id,
    required this.fromLatitude,
    required this.fromLongitude,
    required this.toLatitude,
    required this.toLongitude,
    required this.price,
    required this.rideTimestamp,
    required this.status,
    required this.estimatedDistance,
    required this.estimatedDuration,
    this.actualDistance,
    this.actualDuration,
    required this.paymentStatus,
    this.paymentMethod,
    this.rating,
    this.review,
    this.cancellationReason,
    this.driverArrivalTime,
    required this.customer,
  });

  factory DataFromCurrentRide.fromJson(Map<String, dynamic> json) {
    return DataFromCurrentRide(
      id: json['id'],
      fromLatitude: json['fromLatitude'],
      fromLongitude: json['fromLongitude'],
      toLatitude: json['toLatitude'],
      toLongitude: json['toLongitude'],
      price: json['price'],
      rideTimestamp: DateTime.parse(json['rideTimestamp']),
      status: json['status'],
      estimatedDistance: json['estimatedDistance'],
      estimatedDuration: json['estimatedDuration'],
      actualDistance: json['actualDistance'] != null ? double.tryParse(json['actualDistance'].toString()) : null,
      actualDuration: json['actualDuration'],
      paymentStatus: json['paymentStatus'],
      paymentMethod: json['paymentMethod'],
      rating: json['rating'],
      review: json['review'],
      cancellationReason: json['cancellationReason'],
      driverArrivalTime: json['driverArrivalTime'],
      customer: Customer.fromJson(json['customer']),
    );
  }

  // Method to convert DataFromCurrentRide to JSON for QR code
  Map<String, dynamic> toQrJson() {
    return {
      'id': id,
      'from': {
        'latitude': fromLatitude,
        'longitude': fromLongitude,
      },
      'to': {
        'latitude': toLatitude,
        'longitude': toLongitude,
      },
      'price': price,
      'rideTimestamp': rideTimestamp.toIso8601String(),
      'status': status,
      'estimatedDistance': estimatedDistance,
      'estimatedDuration': estimatedDuration,
      'paymentStatus': paymentStatus,
      'customer': {
        'id': customer.id,
        'fullname': customer.fullname,
        'phone': customer.phone,
        'email': customer.email,
      },
    };
  }
}

class Customer {
  int id;
  String fullname;
  String address;
  String phone;
  String email;
  bool blacklisted;
  String ppPhoto;
  DateTime dob;

  Customer({
    required this.id,
    required this.fullname,
    required this.address,
    required this.phone,
    required this.email,
    required this.blacklisted,
    required this.ppPhoto,
    required this.dob,
  });

  // Factory constructor to create a User from JSON
  factory Customer.fromJson(Map<String, dynamic> json) {
    return Customer(
      id: json['id'],
      fullname: json['fullname'],
      address: json['address'],
      phone: json['phone'],
      email: json['email'],
      blacklisted: json['blacklisted'],
      ppPhoto: json['pp_photo'],
      dob: DateTime.parse(json['dob']),
    );
  }

  // Method to convert User to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'fullname': fullname,
      'address': address,
      'phone': phone,
      'email': email,
      'blacklisted': blacklisted,
      'pp_photo': ppPhoto,
      'dob': dob.toIso8601String(),
    };
  }
}
