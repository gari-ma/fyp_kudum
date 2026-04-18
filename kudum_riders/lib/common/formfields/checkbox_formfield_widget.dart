import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:riders_app/common/formfield_widget.dart';
import 'package:riders_app/models/form_structure_model.dart';
import 'package:riders_app/widgets/inputs.dart';

class CheckBoxFieldWidget implements FormFieldWidget {
  @override
  Widget formWidget(FormStructureModelWithTextEditingController fsm) {
    return Text("I am checkbox");
  }
}
