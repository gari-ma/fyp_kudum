import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kudum_driver/consts.dart';
import 'package:kudum_driver/screens/signup/model/form_data.dart';

class RegisterFormDataNotifier extends StateNotifier<RegisterFormData> {
  RegisterFormDataNotifier()
      : super(const RegisterFormData(
          fullname: '',
          phoneNumber: '',
          dob: '',
          email: '',
          residentalAddress: '',
          yearOfExperience: '',
          password: '',
          vehicleType: VehicleType.scooter,
          ppSizePhotoUrl: '',
          vehiclePhotoUrl: '',
          licencePhotoUrl: '',
          proofOfInsuranceUrl: '',
          bluebookUrl: '',
          vehicleNumber: '',
          licenceNumber: '',
        ));

  void updateFullname(String value) {
    state = state.copyWith(fullname: value);
  }

  void updatePhoneNumber(String value) {
    state = state.copyWith(phoneNumber: value);
  }

  void updateDob(String value) {
    state = state.copyWith(dob: value);
  }

  void updateEmail(String value) {
    state = state.copyWith(email: value);
  }

  void updateResidentalAddress(String value) {
    state = state.copyWith(residentalAddress: value);
  }

  void updateYearOfExperience(String value) {
    state = state.copyWith(yearOfExperience: value);
  }

  void updatePassword(String value) {
    state = state.copyWith(password: value);
  }

  void updateVehicleType(VehicleType value) {
    state = state.copyWith(vehicleType: value);
  }

  void updatePpSizePhotoUrl(String value) {
    state = state.copyWith(ppSizePhotoUrl: value);
  }

  void updateVehiclePhotoUrl(String value) {
    state = state.copyWith(vehiclePhotoUrl: value);
  }

  void updateLicencePhotoUrl(String value) {
    state = state.copyWith(licencePhotoUrl: value);
  }

  void updateProofOfInsuranceUrl(String value) {
    state = state.copyWith(proofOfInsuranceUrl: value);
  }

  void updateBluebookUrl(String value) {
    state = state.copyWith(bluebookUrl: value);
  }

  void updateVehicleNumber(String value) {
    state = state.copyWith(vehicleNumber: value);
  }

  void updateLicenceNumber(String value) {
    state = state.copyWith(licenceNumber: value);
  }

  void clear() {
    state = state.copyWith(
      fullname: '',
      phoneNumber: '',
      dob: '',
      email: '',
      residentalAddress: '',
      yearOfExperience: '',
      password: '',
      vehicleType: VehicleType.scooter, // Adjust based on your VehicleType enum
      ppSizePhotoUrl: '',
      vehiclePhotoUrl: '',
      licencePhotoUrl: '',
      proofOfInsuranceUrl: '',
      bluebookUrl: '',
      vehicleNumber: '',
      licenceNumber: '',
    );
  }
}

// The provider
final registerFormDataProvider = StateNotifierProvider<RegisterFormDataNotifier, RegisterFormData>(
  (ref) => RegisterFormDataNotifier(),
);
