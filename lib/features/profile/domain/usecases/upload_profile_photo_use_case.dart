import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:mentra/core/error/failure.dart';
import 'package:mentra/features/profile/domain/repo/profile_repo.dart';

class UploadProfilePhotoUseCase {
  final ProfileRepo _profileRepo;

  UploadProfilePhotoUseCase(this._profileRepo);

  Future<Either<Failure, String>> call(File image) async {
    return await _profileRepo.uploadProfilePhoto(image);
  }
}
