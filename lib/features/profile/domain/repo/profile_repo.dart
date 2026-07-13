import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:mentra/core/error/failure.dart';
import 'package:mentra/features/profile/domain/entities/user_entity.dart';

abstract class ProfileRepo {
  Future<Either<Failure, UserEntity>> getProfile();
    Future<Either<Failure, String>> uploadProfilePhoto(File image);

}
