import 'package:riders_app/models/form_structure_model.dart';

abstract class ServicesFormsApi {
  Future<List<FormStructureModel>> getFormStructure(int categoryId);

  Future<bool> submitForm(int catId, List<String> responses);
}
