import 'package:dartz/dartz.dart';
import 'package:mentra/core/error/failure.dart';
import 'package:mentra/features/user_settings/domain/entities/user_settings_entity.dart';

abstract class UserSettingsRepo {
  Future<Either<Failure, UserSettingsEntity>> getUserSettings();
}
