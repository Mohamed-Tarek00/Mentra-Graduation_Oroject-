import 'package:dartz/dartz.dart';
import 'package:mentra/core/error/failure.dart';
import 'package:mentra/features/profile/domain/entities/user_entity.dart';
import 'package:mentra/features/profile/domain/repo/profile_repo.dart';

class ProfileUsecase {
  final ProfileRepo _profileRepo;

  ProfileUsecase(this._profileRepo);

  Future<Either<Failure, UserEntity>> call() async {
    return await _profileRepo.getProfile();
  }
}
