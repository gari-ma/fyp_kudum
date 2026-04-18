import 'package:flutter/material.dart';
import 'package:riders_app/common/formfield_widget.dart';
import 'package:riders_app/models/form_structure_model.dart';
import 'package:riders_app/widgets/inputs.dart';

class TextFormFieldWidget implements FormFieldWidget {
  @override
  Widget formWidget(FormStructureModelWithTextEditingController fsm) {
    return KudumTextField(
        inputType: TextInputType.name, placeholder: "Enter your ${fsm.fieldName}", controller: fsm.textEditingController, enabled: true, isObscure: false, prefixIcon: Icon(Icons.account_circle));
  }
}
