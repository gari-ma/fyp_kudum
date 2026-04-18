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
    return UserModel(id: json['id'], fullName: json['fullName'], address: json['address'], email: json['email'], ppPhoto: json['ppPhoto'], dob: json['dob'], phone: json['phone_number']);
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};

    if (id != null) data['id'] = id;
    if (fullName != null) data['fullName'] = fullName;
    if (address != null) data['address'] = address;
    if (email != null) data['email'] = email;
    if (ppPhoto != null) data['ppPhoto'] = ppPhoto;
    if (dob != null) data['dob'] = dob;
    if (phone != null) data['phone_number'] = phone;

    return data;
  }
}
