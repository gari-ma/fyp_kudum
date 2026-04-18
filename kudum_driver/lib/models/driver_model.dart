import 'package:kudum_driver/consts.dart';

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
  final double latitude;
  final double longitude;
  final bool isOnline;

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
    required this.isOnline,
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
      ppPhoto: (json['pp_photo'] as String).replaceFirst(RegExp(r'^https?:\/\/[^\/]+'), kMainApiBaseUrl),
      userType: json['user_type'],
      latitude: double.parse(json['latitude']),
      longitude: double.parse(json['longitude']),
      isOnline: json["isOnline"],
    );
  }
}
