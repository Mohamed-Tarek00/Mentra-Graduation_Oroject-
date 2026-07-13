import 'package:dartz/dartz.dart';
import 'package:mentra/core/error/failure.dart';
import 'package:mentra/features/auth/domain/entities/auth_response_entity.dart';
import 'package:mentra/features/auth/domain/entities/register_request_entity.dart';
import 'package:mentra/features/auth/domain/repo/auth_repo.dart';

class RegisterUsecase {
  final AuthRepo authRepo;

  RegisterUsecase(this.authRepo);

  Future<Either<Failure, AuthResponseEntity>> call(
    RegisterRequestEntity request,
  ) async {
    return authRepo.register(request);
  }
}
