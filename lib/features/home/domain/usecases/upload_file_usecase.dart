import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:mentra/core/error/failure.dart';
import 'package:mentra/features/home/domain/entities/upload_file_response_entity.dart';
import 'package:mentra/features/home/domain/repo/home_repo.dart';

class UploadFileUsecase {
  final HomeRepo _homeRepo;

  UploadFileUsecase(this._homeRepo);

  Future<Either<Failure, UploadFileResponseEntity>> call(File file) async {
    return _homeRepo.uploadFile(file);
  }
}
