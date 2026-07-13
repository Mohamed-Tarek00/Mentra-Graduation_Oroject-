import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:mentra/core/error/failure.dart';
import 'package:mentra/core/utils/handle_request.dart';
import 'package:mentra/features/home/data/data_source/home_data_source.dart';
import 'package:mentra/features/home/domain/entities/upload_file_response_entity.dart';
import 'package:mentra/features/home/domain/repo/home_repo.dart';

class HomeRepoImpl implements HomeRepo {
  final HomeDataSource _homeDataSource;

  HomeRepoImpl(this._homeDataSource);

  @override
  Future<Either<Failure, UploadFileResponseEntity>> uploadFile(File file) {
    return handleRequest<UploadFileResponseEntity>(
      request: () async {
        final responseModel = await _homeDataSource.uploadFile(file);
        return responseModel.toEntity();
      },
    );
  }
}
