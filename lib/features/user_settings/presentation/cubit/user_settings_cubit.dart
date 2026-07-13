import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:mentra/features/user_settings/domain/entities/user_settings_entity.dart';
import 'package:mentra/features/user_settings/domain/use_case/user_settings_use_case.dart';

part 'user_settings_state.dart';

class UserSettingsCubit extends Cubit<UserSettingsState> {
  final UserSettingsUseCase _settingsUseCase;
  UserSettingsCubit(this._settingsUseCase) : super(UserSettingsInitial());

  Future<void> getUserSettings() async {
    final result = await _settingsUseCase.call();
    result.fold(
      (failure) => emit(UserSettingsFailure(failure.errorMessage)),
      (response) => emit(UserSettingsSuccess(response)),
    );
  }
}
