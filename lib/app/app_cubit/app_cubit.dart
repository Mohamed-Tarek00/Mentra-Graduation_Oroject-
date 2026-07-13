import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:mentra/core/utils/app_preferences.dart';
import 'package:mentra/features/profile/domain/entities/user_entity.dart';
import 'package:mentra/features/profile/domain/usecases/profile_usecase.dart';
import 'package:mentra/features/user_settings/domain/entities/user_settings_entity.dart';
import 'package:mentra/features/user_settings/domain/use_case/user_settings_use_case.dart';
part 'app_state.dart';

class AppCubit extends Cubit<AppState> {
  AppCubit(this.appPreferences, this.profileUsecase, this.userSettingsUseCase)
    : super(AppState.initial());

  final AppPreferences appPreferences;
  final ProfileUsecase profileUsecase;
  final UserSettingsUseCase userSettingsUseCase;

  bool _initialized = false;

  Future<void> setToken(String token) async {
    await appPreferences.saveToken(token: token);
    _initialized = false;
  }

  Future<void> updateUserSettings(UserSettingsEntity settings) async {
    await appPreferences.saveUserSettings(settings);

    emit(state.copyWith(settings: settings, status: AppStatus.authenticated));
  }

  Future<void> updateUserProfile(UserEntity updatedUser) async {
    await appPreferences.saveUserProfile(updatedUser);
    emit(state.copyWith(user: updatedUser));
  }

  Future<void> loadAppData() async {
    if (_initialized) return;
    _initialized = true;

    emit(state.copyWith(status: AppStatus.loading));

    final token = await appPreferences.getToken();

    if (token == null || token.isEmpty) {
      emit(state.copyWith(status: AppStatus.unauthenticated));
      return;
    }

    try {
      final cachedUser = await appPreferences.getUserProfile();
      final cachedSettings = await appPreferences.getUserSettings();

      if (cachedUser != null && cachedSettings != null) {
        emit(
          state.copyWith(
            status: AppStatus.authenticated,
            token: token,
            user: cachedUser,
            settings: cachedSettings,
          ),
        );
        return;
      }

      await _fetchFromApi(token);
    } catch (e) {
      emit(state.copyWith(status: AppStatus.error, errorMessage: e.toString()));
    }
  }

  Future<void> _fetchFromApi(String token) async {
    final profileResult = await profileUsecase();
    final settingsResult = await userSettingsUseCase();

    UserEntity? user;
    UserSettingsEntity? settings;

    profileResult.fold(
      (failure) => debugPrint('❌ Profile failed: ${failure.errorMessage}'),
      (data) => user = data,
    );

    settingsResult.fold(
      (failure) => debugPrint('❌ Settings failed: ${failure.errorMessage}'),
      (data) => settings = data,
    );

    if (user != null && settings != null) {
      await appPreferences.saveUserProfile(user!);
      await appPreferences.saveUserSettings(settings!);

      emit(
        state.copyWith(
          status: AppStatus.authenticated,
          token: token,
          user: user,
          settings: settings,
        ),
      );
    } else {
      emit(
        state.copyWith(
          status: AppStatus.error,
          errorMessage: "Failed to load user data",
        ),
      );
    }
  }

  Future<void> logout() async {
    await appPreferences.clearAllData();

    _initialized = false;

    emit(const AppState(status: AppStatus.unauthenticated));
  }
}
