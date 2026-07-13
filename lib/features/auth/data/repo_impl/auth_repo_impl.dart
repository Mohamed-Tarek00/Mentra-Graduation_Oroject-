import 'package:dartz/dartz.dart';
import 'package:mentra/core/error/failure.dart';
import 'package:mentra/core/utils/handle_request.dart';
import 'package:mentra/features/auth/data/data_sources/auth_data_source.dart';
import 'package:mentra/features/auth/data/models/login_request_model.dart';
import 'package:mentra/features/auth/data/models/register_request_model.dart';
import 'package:mentra/features/auth/data/models/reset_password_request_model.dart';
import 'package:mentra/features/auth/domain/entities/auth_response_entity.dart';
import 'package:mentra/features/auth/domain/entities/login_request_entity.dart';
import 'package:mentra/features/auth/domain/entities/register_request_entity.dart';
import 'package:mentra/features/auth/domain/entities/reset_password_request_entity.dart';
import 'package:mentra/features/auth/domain/entities/reset_password_response_entity.dart';
import 'package:mentra/features/auth/domain/repo/auth_repo.dart';

class AuthRepoImpl implements AuthRepo {
  final AuthDataSource _authDataSource;

  AuthRepoImpl(this._authDataSource);

  @override
  Future<Either<Failure, AuthResponseEntity>> register(
    RegisterRequestEntity entity,
  ) async {
    final model = RegisterRequestModel.fromEntity(entity);
    return handleRequest<AuthResponseEntity>(
      request: () async {
        final responseModel = await _authDataSource.register(model);
        return responseModel.toEntity();
      },
    );
  }

  @override
  Future<Either<Failure, AuthResponseEntity>> login(LoginRequestEntity entity) {
    final model = LoginRequestModel.fromEntity(entity);
    return handleRequest<AuthResponseEntity>(
      request: () async {
        final responseModel = await _authDataSource.login(model);
        return responseModel.toEntity();
      },
    );
  }

  @override
  Future<Either<Failure, ResetPasswordResponseEntity>> resetPassword(
    ResetPasswordRequestEntity entity,
  ) {
    final model = ResetPasswordRequestModel.fromEntity(entity);
    return handleRequest<ResetPasswordResponseEntity>(
      request: () async {
        final responseModel = await _authDataSource.resetPassword(model);
        return responseModel.toEntity();
      },
    );
  }
}
