import 'package:dartz/dartz.dart';
import 'package:mentra/core/error/failure.dart';
import 'package:mentra/core/utils/handle_request.dart';
import 'package:mentra/features/user_settings/data/data_source/user_settings_data_source.dart';
import 'package:mentra/features/user_settings/domain/entities/user_settings_entity.dart';
import 'package:mentra/features/user_settings/domain/repo/user_settings_repo.dart';

class UserSettingsRepoImpl implements UserSettingsRepo {
  final UserSettingsDataSource _dataSource;

  UserSettingsRepoImpl(this._dataSource);

  @override
  Future<Either<Failure, UserSettingsEntity>> getUserSettings() {
    return handleRequest<UserSettingsEntity>(
      request: () async {
        final model = await _dataSource.getUserSettings();
        return model.toEntity();
      },
    );
  }
}
