import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:mentra/core/error/failure.dart';
import 'package:mentra/core/utils/handle_request.dart';
import 'package:mentra/features/profile/data/data_source/profile_data_source.dart';
import 'package:mentra/features/profile/domain/entities/user_entity.dart';
import 'package:mentra/features/profile/domain/repo/profile_repo.dart';

class ProfileRepoImpl implements ProfileRepo {
  final ProfileDataSource _profileDataSource;

  ProfileRepoImpl(this._profileDataSource);
  @override
  Future<Either<Failure, UserEntity>> getProfile() {
    return handleRequest<UserEntity>(
      request: () async {
        final userModel = await _profileDataSource.getProfile();

        return userModel.toEntity();
      },
    );
  }
  @override
  Future<Either<Failure, String>> uploadProfilePhoto(File image) {
    return handleRequest<String>(
      request: () async {
        final path = await _profileDataSource.uploadProfilePhoto(image);
        return path;
      },
    );
  }
}
