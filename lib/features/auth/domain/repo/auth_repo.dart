import 'package:dartz/dartz.dart';
import 'package:mentra/core/error/failure.dart';
import 'package:mentra/features/auth/domain/entities/auth_response_entity.dart';
import 'package:mentra/features/auth/domain/entities/login_request_entity.dart';
import 'package:mentra/features/auth/domain/entities/register_request_entity.dart';
import 'package:mentra/features/auth/domain/entities/reset_password_request_entity.dart';
import 'package:mentra/features/auth/domain/entities/reset_password_response_entity.dart';

abstract class AuthRepo {
  Future<Either<Failure, AuthResponseEntity>> register(
    RegisterRequestEntity entity,
  );
  Future<Either<Failure, AuthResponseEntity>> login(LoginRequestEntity entity);
  Future<Either<Failure, ResetPasswordResponseEntity>> resetPassword(
    ResetPasswordRequestEntity entity,
  );
}
