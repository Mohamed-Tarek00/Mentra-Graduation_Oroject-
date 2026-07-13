import 'dart:io';
import 'package:dio/dio.dart';
import 'package:mentra/core/utils/api_service.dart';
import 'package:mentra/features/profile/data/models/user_model.dart';

abstract class ProfileDataSource {
  Future<UserModel> getProfile();
    Future<String> uploadProfilePhoto(File image);

}

class ProfileDataSourceImpl implements ProfileDataSource {
  final ApiService _apiService;

  ProfileDataSourceImpl(this._apiService);

  @override
  Future<UserModel> getProfile() async {
    final response = await _apiService.get(endPoint: 'User/profile');
    return UserModel.fromJson(response.data as Map<String, dynamic>);
  }
   @override
  Future<String> uploadProfilePhoto(File image) async {
    final formData = FormData.fromMap({
      "file": await MultipartFile.fromFile(
        image.path,
        filename: image.path.split('/').last,
      ),
    });

    final response = await _apiService.post(
      endPoint: 'User/upload-photo',
      data: formData,
      options: Options(
        contentType: "multipart/form-data",
      )
    );

    return response["profilePicturePath"];
  }
}
