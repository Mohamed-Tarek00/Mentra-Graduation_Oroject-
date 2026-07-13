import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:mentra/core/error/failure.dart';
import 'package:mentra/features/home/domain/entities/upload_file_response_entity.dart';

abstract class HomeRepo {
  Future<Either<Failure, UploadFileResponseEntity>> uploadFile(File file);
}
