import 'package:flutter/material.dart';
import 'package:riders_app/models/form_structure_model.dart';

abstract class FormFieldWidget {
  Widget formWidget(FormStructureModelWithTextEditingController fsm);
}
