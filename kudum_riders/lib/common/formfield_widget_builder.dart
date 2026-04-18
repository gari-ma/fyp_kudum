import 'package:flutter/material.dart';
import 'package:riders_app/common/formfields/date_field_widget.dart';
import 'package:riders_app/common/formfields/dropdown_formfield_widget.dart';
import 'package:riders_app/common/formfields/number_formfield.dart';
import 'package:riders_app/common/formfields/text_formfield_widget.dart';
import 'package:riders_app/models/form_structure_model.dart';

import 'formfield_widget.dart';

class FormFieldWidgetBuilder {
  late FormFieldWidget widget;
  late FormStructureModelWithTextEditingController fsm;

  FormFieldWidgetBuilder builder(FormStructureModelWithTextEditingController fsm) {
    this.fsm = fsm;
    if (fsm.fieldType == "text") {
      widget = TextFormFieldWidget();
    } else if (fsm.fieldType == "number") {
      widget = NumberFormFieldWidget();
    } else if (fsm.fieldType == "dropdown") {
      widget = DropdownFormFieldWidget();
    } else if (fsm.fieldType == "date") {
      widget = DateFieldWidget();
    } else {
      throw Exception("Form Field Widget not defined.");
    }
    return this;
  }

  Widget build() {
    return widget.formWidget(fsm);
  }
}
