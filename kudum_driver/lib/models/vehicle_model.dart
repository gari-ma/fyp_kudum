import 'package:kudum_driver/consts.dart';

class Vehicle {
  final int id;
  final String photo;
  final String licencePhoto;
  final String proofOfInsurance;
  final String vehicleNumber;
  final String licenceNumber;
  final String vehicleType;
  final String vehicleRegistrationPhoto;

  Vehicle({
    required this.id,
    required this.photo,
    required this.licencePhoto,
    required this.proofOfInsurance,
    required this.vehicleNumber,
    required this.licenceNumber,
    required this.vehicleType,
    required this.vehicleRegistrationPhoto,
  });

  factory Vehicle.fromJson(Map<String, dynamic> json) {
    var baseUrl = kMainApiBaseUrl;
    return Vehicle(
      id: json['id'] as int,
      photo: (json['photo'] as String).replaceFirst(RegExp(r'^https?:\/\/[^\/]+'), baseUrl),
      licencePhoto: (json['licence_photo'] as String).replaceFirst(RegExp(r'^https?:\/\/[^\/]+'), baseUrl),
      proofOfInsurance: (json['proof_of_insurance'] as String).replaceFirst(RegExp(r'^https?:\/\/[^\/]+'), baseUrl),
      vehicleNumber: json['vehicle_number'] as String,
      licenceNumber: json['licence_number'] as String,
      vehicleType: json['vehicle_type'] as String,
      vehicleRegistrationPhoto: (json['vehicle_registration_photo'] as String).replaceFirst(RegExp(r'^https?:\/\/[^\/]+'), baseUrl),
    );
  }



  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'photo': photo,
      'licence_photo': licencePhoto,
      'proof_of_insurance': proofOfInsurance,
      'vehicle_number': vehicleNumber,
      'licence_number': licenceNumber,
      'vehicle_type': vehicleType,
      'vehicle_registration_photo': vehicleRegistrationPhoto,
    };
  }
}
