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
  final Driver driver;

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
    required this.driver,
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
      driver: Driver.fromJson(json['driver']),
    );
  }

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
      'driver': {
        'id': driver.id,
        'fullname': driver.name,
        'phone': driver.phone,
        'email': driver.email,
      },
    };
  }
}

class Driver {
  final int id;
  final String name;
  final String phone;
  final DateTime dob;
  final String email;
  final String residentialAddress;
  final int driverYearsExperience;
  final String ppPhoto;
  final bool userType;
  final String latitude;
  final String longitude;

  Driver({
    required this.id,
    required this.name,
    required this.phone,
    required this.dob,
    required this.email,
    required this.residentialAddress,
    required this.driverYearsExperience,
    required this.ppPhoto,
    required this.userType,
    required this.latitude,
    required this.longitude,
  });

  factory Driver.fromJson(Map<String, dynamic> json) {
    return Driver(
      id: json['id'],
      name: json['name'],
      phone: json['phone'],
      dob: DateTime.parse(json['dob']),
      email: json['email'],
      residentialAddress: json['residential_address'],
      driverYearsExperience: json['driver_years_experience'],
      ppPhoto: json['pp_photo'],
      userType: json['user_type'],
      latitude: json['latitude'],
      longitude: json['longitude'],
    );
  }
}
