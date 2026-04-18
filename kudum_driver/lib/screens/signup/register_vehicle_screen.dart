import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:kudum_driver/api/file_upload_api.dart';
import 'package:kudum_driver/api/impl/file_upload_api.dart';
import 'package:kudum_driver/consts.dart';
import 'package:kudum_driver/screens/signup/provider/form_data_provider.dart';
import 'package:kudum_driver/screens/signup/register_end_screen.dart';
import 'package:kudum_driver/screens/signup/widgets/custom_image_upload_button.dart';
import 'package:kudum_driver/screens/signup/widgets/custom_text_input.dart';
import 'package:kudum_driver/utils/extensions.dart';
import 'package:kudum_driver/widgets/buttons.dart';

class RegisterVehicleScreen extends ConsumerStatefulWidget {
  static const route = "/register/vehicle";

  const RegisterVehicleScreen({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _RegisterVehicleScreenState();
}

class _RegisterVehicleScreenState extends ConsumerState<RegisterVehicleScreen> {
  final ImagePicker _picker = ImagePicker();
  late VehicleType _vehicleType;
  late final TextEditingController _vehicleNumber;
  late final TextEditingController _licenceNumber;
  final FileUploadApi _fileUploadApi = FileUploadApiImpl();

  @override
  void initState() {
    super.initState();

    final formData = ref.read(registerFormDataProvider);

    _vehicleNumber = TextEditingController(text: formData.vehicleNumber);
    _licenceNumber = TextEditingController(text: formData.licenceNumber);
    _vehicleType = formData.vehicleType;
  }

  @override
  void dispose() {
    _vehicleNumber.dispose();
    _licenceNumber.dispose();
    super.dispose();
  }

  Future<void> _onImageButtonPressed(DocumentType docType) async {
    final formDataNotifier = ref.read(registerFormDataProvider.notifier);

    _picker.pickImage(source: ImageSource.gallery).then((XFile? file) async {
      if (file == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("No file selected."),
          ),
        );

        return;
      }

      // get the file, send this to the api
      final uploadPath = await _fileUploadApi.uploadSingle(file.path);
      if (docType == DocumentType.ppSizePhoto) {
        formDataNotifier.updatePpSizePhotoUrl(uploadPath);
      } else if (docType == DocumentType.bluebookPhoto) {
        formDataNotifier.updateBluebookUrl(uploadPath);
      } else if (docType == DocumentType.licencePhoto) {
        formDataNotifier.updateLicencePhotoUrl(uploadPath);
      } else if (docType == DocumentType.proofOfInsurancePhoto) {
        formDataNotifier.updateProofOfInsuranceUrl(uploadPath);
      } else if (docType == DocumentType.vehiclePhoto) {
        formDataNotifier.updateVehiclePhotoUrl(uploadPath);
      } else {
        throw Exception("The ${docType.toString()} is not supported.");
      }

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Uploaded"),
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final formDataNotifier = ref.read(registerFormDataProvider.notifier);

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            // mainAxisAlignment: MainAxisAlignment.,
            children: [
              Hero(
                tag: "logo",
                child: Image.asset(
                  "assets/logo.gif",
                  width: 0.3 * context.width,
                ),
              ),
              Column(
                children: [
                  _vehicleTypeCheckbox(context),
                  _otherVehicleInfoSection(context, formDataNotifier),
                  _documentPhotoSection(context),
                  KudumButton(
                    text: "REGISTER",
                    type: ButtonType.primary,
                    onPressed: () => context.push(RegisterEndScreen.route),
                  ),
                ],
              ),
              const SizedBox(
                height: 15,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Column _otherVehicleInfoSection(BuildContext context, RegisterFormDataNotifier formDataNotifier) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 10,
          ),
          width: context.width,
          child: const Text(
            "Vehicle Information",
            textAlign: TextAlign.left,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 20,
            ),
          ),
        ),
        CustomTextInput(
            obscure: false, inputType: TextInputType.datetime, placeholder: 'Vehicle Number', controller: _vehicleNumber, onChanged: (value) => formDataNotifier.updateVehicleNumber(value)),
        CustomTextInput(
          obscure: false,
          inputType: TextInputType.emailAddress,
          placeholder: 'Licence Number',
          controller: _licenceNumber,
          onChanged: (value) => formDataNotifier.updateLicenceNumber(value),
        ),
      ],
    );
  }

  Column _documentPhotoSection(BuildContext context) {
    final formData = ref.watch(registerFormDataProvider);

    return Column(
      children: [
        const SizedBox(
          height: 10,
        ),
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 10,
          ),
          width: context.width,
          child: const Text(
            "Select Documents Photo",
            textAlign: TextAlign.left,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 20,
            ),
          ),
        ),
        const SizedBox(
          height: 10,
        ),
        ImageUploadButton(
          text: "Select PP Size Photo",
          onPressed: () => _onImageButtonPressed(DocumentType.ppSizePhoto),
          imageUrl: formData.ppSizePhotoUrl.isEmpty ? null : formData.ppSizePhotoUrl,
        ),
        ImageUploadButton(
          text: "Select Vehicle Photo",
          onPressed: () => _onImageButtonPressed(DocumentType.vehiclePhoto),
          imageUrl: formData.vehiclePhotoUrl.isEmpty ? null : formData.vehiclePhotoUrl,
        ),
        ImageUploadButton(
          text: "Select Licence Photo",
          onPressed: () => _onImageButtonPressed(DocumentType.licencePhoto),
          imageUrl: formData.licencePhotoUrl.isEmpty ? null : formData.licencePhotoUrl,
        ),
        ImageUploadButton(
          text: "Select Proof of Insurance Photo",
          onPressed: () => _onImageButtonPressed(DocumentType.proofOfInsurancePhoto),
          imageUrl: formData.proofOfInsuranceUrl.isEmpty ? null : formData.proofOfInsuranceUrl,
        ),
        ImageUploadButton(
          text: "Select Bluebook Photo",
          onPressed: () => _onImageButtonPressed(DocumentType.bluebookPhoto),
          imageUrl: formData.bluebookUrl.isEmpty ? null : formData.bluebookUrl,
        ),
        const SizedBox(
          height: 10,
        ),
      ],
    );
  }

  Widget _vehicleTypeCheckbox(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 10,
          ),
          width: context.width,
          child: const Text(
            "Select Vehicle Type",
            textAlign: TextAlign.left,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 20,
            ),
          ),
        ),
        Row(
          children: [
            Container(
              width: context.width,
              padding: const EdgeInsets.all(10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _singleVehicleType("assets/scooter.png", VehicleType.scooter),
                  _singleVehicleType("assets/bike.png", VehicleType.motorcycle),
                  _singleVehicleType("assets/rickshaw.png", VehicleType.rickshaw),
                  _singleVehicleType("assets/car.png", VehicleType.carJeepVan),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _singleVehicleType(String asset, VehicleType vehicleType) {
    final formDataNotifier = ref.read(registerFormDataProvider.notifier);

    return GestureDetector(
      onTap: () {
        formDataNotifier.updateVehicleType(vehicleType);
        setState(() {
          _vehicleType = vehicleType;
        });
      },
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: _vehicleType == vehicleType ? Colors.green : Colors.grey[200],
        ),
        child: Image.asset(
          asset,
          width: 50,
        ),
      ),
    );
  }
}
