import 'package:dio/dio.dart';
import 'package:kudum_driver/api/config/dio.dart';
import 'package:kudum_driver/api/file_upload_api.dart';

class FileUploadApiImpl implements FileUploadApi {
  @override
  Future<String> uploadMultiple() {
    // TODO: implement uploadMultiple
    throw UnimplementedError();
  }

  @override
  Future<String> uploadSingle(String file) async {
    String fileName = file.split('/').last;
    FormData formData = FormData.fromMap({
      "file": await MultipartFile.fromFile(file, filename: fileName),
    });
    final response = await dio.post("/upload/single", data: formData);
    return "${dio.options.baseUrl}/${response.data['filePath']}";
  }
}
