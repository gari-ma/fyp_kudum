import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:riders_app/api/services_forms_api.dart';
import 'package:riders_app/common/formfield_widget_builder.dart';
import 'package:riders_app/models/form_structure_model.dart';
import 'package:riders_app/models/service_category_model.dart';
import 'package:riders_app/providers/base_providers.dart';
import 'package:riders_app/providers/service_form_provider.dart';
import 'package:riders_app/utils/services.dart';
import 'package:riders_app/widgets/buttons.dart';

import '../../consts.dart';

class OtherServiceScreen extends ConsumerStatefulWidget {
  static const route = "/other-service";
  final CategoryModel categoryModel;

  const OtherServiceScreen({
    super.key,
    required this.categoryModel,
  });

  @override
  ConsumerState<OtherServiceScreen> createState() => _OtherServiceScreenState();
}

class _OtherServiceScreenState extends ConsumerState<OtherServiceScreen> {
  FormFieldWidgetBuilder formFieldWidgetBuilder = FormFieldWidgetBuilder();
  final List<FormStructureModelWithTextEditingController> formFields = [];
  bool successToggled = false;

  Widget showSuccess() {
    return SizedBox(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            "assets/like.gif",
            height: 80,
          ),
          kVSpacer10,
          const Center(
            child: Text(
              "You request have been successfully submitted.\nYou will receive a call from us shortly.",
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }

  Widget noFields() {
    return SizedBox(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            "assets/sorry.gif",
            height: 80,
          ),
          kVSpacer10,
          const Center(
            child: Text(
              "This service is currently unavailable.",
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final fetchServiceForm =
        ref.watch(fetchFormServicesProvider(widget.categoryModel.id));

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Book Service - ${widget.categoryModel.name}",
          style: kSubtitle.copyWith(color: Colors.white),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
        backgroundColor: kPrimaryColor,
        elevation: 0,
      ),
      body: successToggled
          ? showSuccess()
          : fetchServiceForm.when(
              data: (items) {
                if (items.isEmpty) {
                  return noFields();
                }

                // Populate the formFields list
                formFields.clear();
                formFields.addAll(
                  items.map(
                    (item) => FormStructureModelWithTextEditingController(
                      id: item.id,
                      fieldName: item.fieldName,
                      fieldType: item.fieldType,
                      categoryId: item.categoryId,
                      description: item.description,
                      position: item.position,
                      options: item.options,
                    ),
                  ),
                );

                return ListView.builder(
                  itemCount: items.length + 1,
                  itemBuilder: (context, index) {
                    if (index == items.length) {
                      return KudumButton(
                        needsPadding: true,
                        text: "Book ${widget.categoryModel.name}",
                        type: ButtonType.primary,
                        onPressed: () {
                          _handleFormSubmission();
                        },
                      );
                    }

                    return formFieldWidgetBuilder
                        .builder(formFields[index])
                        .build();
                  },
                );
              },
              error: (x, y) => const Text("Error connecting to backend!"),
              loading: () => const Center(
                child: CircularProgressIndicator(),
              ),
            ),
    );
  }

  void _handleFormSubmission() {
    final Map<int, String> formData = {};

    for (var field in formFields) {
      formData[field.id] = field.getValue();
    }

    // Validate data
    if (_validateFormData(formData)) {
      // Submit data
      _submitFormData(formData);
    } else {
      // Show validation error
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill out all required fields.')),
      );
    }
  }

  bool _validateFormData(Map<int, String> formData) {
    return formData.values.every((value) => value.isNotEmpty);
  }

  Future<void> _submitFormData(Map<int, String> formData) async {
    startLoading(context);
    final ServicesFormsApi serviceFormApi = ref.read(serviceFormApiProvider);

    try {
      var response = await serviceFormApi.submitForm(
        widget.categoryModel.id,
        formData.values.toList(),
      );
      if (response && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Form submitted successfully!')),
        );
        endLoading(context);

        // remove the data
        for (var d in formFields) {
          d.textEditingController.clear();
        }

        setState(() {
          successToggled = true;
        });
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to submit form: $e')),
        );
      }
    }
  }
}
