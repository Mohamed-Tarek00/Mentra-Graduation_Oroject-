import 'dart:io';

import 'package:dio/dio.dart';
import 'package:mentra/core/utils/api_service.dart';
import 'package:mentra/features/home/data/models/upload_file_response_model.dart';

abstract class HomeDataSource {
  Future<UploadFileResponseModel> uploadFile(File file);
}

class HomeDataSourceImpl implements HomeDataSource {
  final ApiService _apiService;

  HomeDataSourceImpl(this._apiService);

  @override
  Future<UploadFileResponseModel> uploadFile(File file) async {
    final fileName = file.path.split('/').last;

    final formData = FormData.fromMap({
      'file': await MultipartFile.fromFile(file.path, filename: fileName),
    });

    final response = await _apiService.post(
      endPoint: 'Document/upload',
      data: formData,
      options: Options(contentType: 'multipart/form-data'),
    );

    return UploadFileResponseModel.fromJson(response);
  }


}
