import 'package:flutter/material.dart';
import 'package:riders_app/common/formfield_widget.dart';
import 'package:riders_app/models/form_structure_model.dart';
import 'package:riders_app/widgets/inputs.dart';

class DateFieldWidget implements FormFieldWidget {
  @override
  Widget formWidget(FormStructureModelWithTextEditingController fsm) {
    return KudumTextField(
      inputType: TextInputType.datetime,
      placeholder: 'Choose Your Date of Birth',
      controller: fsm.textEditingController,
      enabled: true,
      prefixIcon: const Icon(
        Icons.calendar_today,
      ),
    );
  }
}
