
import 'package:mentra/core/utils/api_service.dart';
import 'package:mentra/features/auth/data/models/auth_response_model.dart';
import 'package:mentra/features/auth/data/models/login_request_model.dart';
import 'package:mentra/features/auth/data/models/register_request_model.dart';
import 'package:mentra/features/auth/data/models/reset_password_request_model.dart';
import 'package:mentra/features/auth/data/models/reset_password_response_model.dart';

abstract class AuthDataSource {
  Future<AuthResponseModel> register(RegisterRequestModel request);
  Future<AuthResponseModel> login(LoginRequestModel request);
  Future<ResetPasswordResponseModel> resetPassword(
    ResetPasswordRequestModel request,
  );
}

class AuthDataSourceImpl implements AuthDataSource {
  final ApiService _apiService;
  AuthDataSourceImpl(this._apiService);
  @override
  Future<AuthResponseModel> register(RegisterRequestModel request) async {
    final data = request.toJson();
    final response = await _apiService.post(
      endPoint: 'Auth/register',
      data: data,
    );
    return AuthResponseModel.fromJson(response);
  }

  @override
  Future<AuthResponseModel> login(LoginRequestModel request) async {
    final data = request.toJson();
    final response = await _apiService.post(endPoint: 'Auth/login', data: data);
    return AuthResponseModel.fromJson(response);
  }

  @override
  Future<ResetPasswordResponseModel> resetPassword(
    ResetPasswordRequestModel request,
  ) async {
    final data = request.toJson();
    final response = await _apiService.post(
      endPoint: 'Auth/reset-password',
      data: data,
    );
    return ResetPasswordResponseModel.fromJson(response);
  }
}
