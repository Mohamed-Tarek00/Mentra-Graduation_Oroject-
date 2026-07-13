import 'package:dartz/dartz.dart';
import 'package:mentra/core/error/failure.dart';
import 'package:mentra/features/user_settings/domain/entities/user_settings_entity.dart';
import 'package:mentra/features/user_settings/domain/repo/user_settings_repo.dart';

class UserSettingsUseCase {
  final UserSettingsRepo _settingsRepo;

  UserSettingsUseCase(this._settingsRepo);

  Future<Either<Failure, UserSettingsEntity>> call() async {
    return await _settingsRepo.getUserSettings();
  }
}
