import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:mentra/core/error/failure.dart';

Future<Either<Failure, T>> handleRequest<T>({
  required Future<T> Function() request,

  Failure Function(DioException error)? customDioErrorHandler,
}) async {
  try {
    final response = await request();
    return right(response);
  } on DioException catch (dioError) {
    if (customDioErrorHandler != null) {
      return left(customDioErrorHandler(dioError));
    }

    return left(ServiceFailure.fromDio(dioError));
  } catch (e) {
    return left(ServiceFailure(e.toString()));
  }
}
