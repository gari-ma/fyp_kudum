abstract class FileUploadApi {
  Future<String> uploadSingle(String file);
  Future<String> uploadMultiple();
}
