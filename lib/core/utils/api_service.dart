import 'package:dio/dio.dart';

class ApiService {
  final Dio _dio;

  ApiService(this._dio);

 Future<Response> get({required String endPoint}) async {
    final response = await _dio.get(endPoint);
    return response;
  }

  Future<dynamic> post({
    required String endPoint,
    dynamic data,
    Options? options,
  }) async {
    final response = await _dio.post(endPoint, data: data, options: options);

    return response.data;
  }

  Future<dynamic> put({required String endPoint,  Map? data}) async {
    final response = await _dio.put(endPoint, data: data);
    return response.data;
  }

  Future<dynamic> delete({required String endPoint}) async {
    final response = await _dio.delete(endPoint);
    return response.data;
  }

  Future<Response<ResponseBody>> getStream({
    required String endPoint,
    Options? options,
  }) async {
    final response = await _dio.get<ResponseBody>(endPoint, options: options);
    return response;
  }
}
