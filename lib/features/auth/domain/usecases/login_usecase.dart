import 'package:dartz/dartz.dart';
import 'package:mentra/core/error/failure.dart';
import 'package:mentra/features/auth/domain/entities/auth_response_entity.dart';
import 'package:mentra/features/auth/domain/entities/login_request_entity.dart';
import 'package:mentra/features/auth/domain/repo/auth_repo.dart';

class LoginUsecase {
  final AuthRepo authRepo;

  LoginUsecase(this.authRepo);

  Future<Either<Failure, AuthResponseEntity>> call(
    LoginRequestEntity request,
  ) async {
    return authRepo.login(request);
  }
}
