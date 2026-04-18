import 'package:flutter/material.dart';

import '../../models/form_structure_model.dart';
import '../formfield_widget.dart';

class DropdownFormFieldWidget implements FormFieldWidget {
  String get getValue => selectedCode;
  String selectedCode = '';

  @override
  Widget formWidget(FormStructureModelWithTextEditingController fsm) {
    return Container(
        padding: const EdgeInsets.all(8.0),
        width: double.maxFinite,
        child: DropdownMenu(
            onSelected: (v) {
              fsm.textEditingController.text = v ?? "";
            },
            label: Text("Select ${fsm.fieldName}"),
            width: double.maxFinite,
            dropdownMenuEntries: <DropdownMenuEntry<String>>[
              ...fsm.options.map((item) {
                return DropdownMenuEntry<String>(
                  label: item,
                  value: item,
                );
              }),
            ]));
  }
}
