class SignUpRequestModel {
  final String fullName;
  final String address;
  final String phone;
  final String email;
  final String password;
  final String ppPhoto;
  final String dob;

  SignUpRequestModel({
    required this.fullName,
    required this.address,
    required this.phone,
    required this.email,
    required this.password,
    required this.ppPhoto,
    required this.dob,
  });

  Map<String, dynamic> toJson() {
    return {
      'fullname': fullName,
      'address': address,
      'phone': phone,
      'email': email,
      'password': password,
      'pp_photo': ppPhoto,
      'dob': dob,
    };
  }
}
