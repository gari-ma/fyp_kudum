class UserModel {
  final int? id;
  final String? fullName;
  final String? address;
  final String? email;
  final String? ppPhoto;
  final String? dob;
  final String? phone;

  UserModel({this.id, this.fullName, this.address, this.email, this.ppPhoto, this.dob, this.phone});

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(fullName: json['fullname'], address: json['address'], email: json['email'], ppPhoto: json['pp_photo'], phone: json['phone'], id: json["id"]);
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};

    if (fullName != null && fullName!.isNotEmpty) data['fullname'] = fullName;
    if (address != null && address!.isNotEmpty) data['address'] = address;
    if (email != null && email!.isNotEmpty) data['email'] = email;
    if (ppPhoto != null && ppPhoto!.isNotEmpty) data['pp_photo'] = ppPhoto;
    if (phone != null && phone!.isNotEmpty) data['phone'] = phone;

    return data;
  }
}
