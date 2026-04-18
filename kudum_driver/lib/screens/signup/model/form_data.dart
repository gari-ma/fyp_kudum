import 'package:flutter/material.dart';
import 'package:kudum_driver/consts.dart';

@immutable
class RegisterFormData {
  final String fullname;
  final String phoneNumber;
  final String dob;
  final String email;
  final String residentalAddress;
  final String yearOfExperience;
  final String password;
  final VehicleType vehicleType;
  final String ppSizePhotoUrl;
  final String vehiclePhotoUrl;
  final String licencePhotoUrl;
  final String proofOfInsuranceUrl;
  final String bluebookUrl;
  final String vehicleNumber;
  final String licenceNumber;

  const RegisterFormData({
    required this.fullname,
    required this.phoneNumber,
    required this.dob,
    required this.email,
    required this.residentalAddress,
    required this.yearOfExperience,
    required this.password,
    required this.vehicleType,
    required this.ppSizePhotoUrl,
    required this.vehiclePhotoUrl,
    required this.licencePhotoUrl,
    required this.proofOfInsuranceUrl,
    required this.bluebookUrl,
    required this.vehicleNumber,
    required this.licenceNumber,
  });

  RegisterFormData copyWith({
    String? fullname,
    String? phoneNumber,
    String? dob,
    String? email,
    String? residentalAddress,
    String? yearOfExperience,
    String? password,
    VehicleType? vehicleType,
    String? ppSizePhotoUrl,
    String? vehiclePhotoUrl,
    String? licencePhotoUrl,
    String? proofOfInsuranceUrl,
    String? bluebookUrl,
    String? vehicleNumber,
    String? licenceNumber,
  }) {
    return RegisterFormData(
      fullname: fullname ?? this.fullname,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      dob: dob ?? this.dob,
      email: email ?? this.email,
      residentalAddress: residentalAddress ?? this.residentalAddress,
      yearOfExperience: yearOfExperience ?? this.yearOfExperience,
      password: password ?? this.password,
      vehicleType: vehicleType ?? this.vehicleType,
      ppSizePhotoUrl: ppSizePhotoUrl ?? this.ppSizePhotoUrl,
      vehiclePhotoUrl: vehiclePhotoUrl ?? this.vehiclePhotoUrl,
      licencePhotoUrl: licencePhotoUrl ?? this.licencePhotoUrl,
      proofOfInsuranceUrl: proofOfInsuranceUrl ?? this.proofOfInsuranceUrl,
      bluebookUrl: bluebookUrl ?? this.bluebookUrl,
      vehicleNumber: vehicleNumber ?? this.vehicleNumber,
      licenceNumber: licenceNumber ?? this.licenceNumber,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "full_name": fullname,
      "phone_number": "+977$phoneNumber",
      "dob": dob,
      "email": email,
      "address": residentalAddress,
      "years_of_experience": yearOfExperience,
      "password": password,
      "vehicle_type": vehicleType.toString(),
      "vehicle_number": vehicleNumber,
      "licence_number": licenceNumber,
      "licence_photo": licencePhotoUrl,
      "pp_photo": ppSizePhotoUrl,
      "vehicle_photo": vehiclePhotoUrl,
      "proof_of_insurance_photo": proofOfInsuranceUrl,
      "bluebook_photo": bluebookUrl,
    };
  }
}
