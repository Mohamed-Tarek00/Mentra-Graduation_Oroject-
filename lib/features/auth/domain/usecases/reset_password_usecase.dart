import 'package:mentra/features/auth/domain/repo/auth_repo.dart';
import 'package:mentra/features/auth/domain/entities/reset_password_request_entity.dart';
import 'package:mentra/features/auth/domain/entities/reset_password_response_entity.dart';
import 'package:dartz/dartz.dart';
import 'package:mentra/core/error/failure.dart';

class ResetPasswordUsecase {
  final AuthRepo authRepo;

  ResetPasswordUsecase(this.authRepo);

  Future<Either<Failure, ResetPasswordResponseEntity>> call(
    ResetPasswordRequestEntity request,
  ) async {
    return authRepo.resetPassword(request);
  }
}
