import 'package:dio/dio.dart';

class Failure {
  final String errorMessage;

  Failure(this.errorMessage);

  @override
  String toString() => errorMessage;
}

class ServiceFailure extends Failure {
  ServiceFailure(super.message);

  factory ServiceFailure.fromDio(DioException error) {
    final response = error.response;
    //  final data = response?.data;

    switch (error.type) {
      case DioExceptionType.connectionTimeout:
        return ServiceFailure('Connection timeout. Please try again.');

      case DioExceptionType.sendTimeout:
        return ServiceFailure('Request timeout while sending data.');

      case DioExceptionType.receiveTimeout:
        return ServiceFailure('Server took too long to respond.');

      case DioExceptionType.badCertificate:
        return ServiceFailure('Secure connection failed.');

      case DioExceptionType.cancel:
        return ServiceFailure('Request was cancelled.');

      case DioExceptionType.connectionError:
        return ServiceFailure('No internet connection.');

      case DioExceptionType.unknown:
        return ServiceFailure('Unexpected error occurred.');

      case DioExceptionType.badResponse:
        return _handleBadResponse(response);
    }
  }

  static ServiceFailure _handleBadResponse(Response? response) {
    final data = response?.data;
    final statusCode = response?.statusCode;

    final message = _extractMessage(data);

    switch (statusCode) {
      case 400:
        return ServiceFailure(message ?? 'Invalid request.');
      case 401:
        return ServiceFailure(message ?? 'Invalid email or password.');
      case 403:
        return ServiceFailure(message ?? 'Access denied.');
      case 404:
        return ServiceFailure(message ?? 'Not found.');
      case 422:
        return ServiceFailure(message ?? 'Validation error.');
      case 500:
        return ServiceFailure('Server error. Try again later.');
      default:
        return ServiceFailure(message ?? 'Unexpected error: $statusCode');
    }
  }

  static String? _extractMessage(dynamic data) {
    if (data is Map<String, dynamic>) {
      return data['message'] ?? data['error'] ?? data['detail'];
    }
    return null;
  }
}
