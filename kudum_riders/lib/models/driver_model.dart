import 'dart:convert';

class DriverModel {
  int? id;
  String? name;
  String? email;
  String? residentialAddress;
  int? driverYearsExperience;
  String? ppPhoto;
  double? latitude;
  double? longitude;
  String? distance;

  DriverModel({
    this.id,
    this.name,
    this.email,
    this.residentialAddress,
    this.driverYearsExperience,
    this.ppPhoto,
    this.latitude,
    this.longitude,
    this.distance,
  });

  factory DriverModel.fromJson(Map<String, dynamic> json) {
    return DriverModel(
      id: json['id'] as int?,
      name: json['name'] as String?,
      email: json['email'] as String?,
      residentialAddress: json['residential_address'] as String?,
      driverYearsExperience: json['driver_years_experience'] as int?,
      ppPhoto: json['pp_photo'] as String?,
      latitude: double.parse(json['latitude']),
      longitude: double.parse(json['longitude']),
      distance: (json['distance'] as double).toStringAsFixed(2),
    );
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['name'] = name;
    map['email'] = email;
    map['residential_address'] = residentialAddress;
    map['driver_years_experience'] = driverYearsExperience;
    map['pp_photo'] = ppPhoto;
    map['latitude'] = latitude;
    map['longitude'] = longitude;
    map['distance'] = distance;
    return map;
  }
}
