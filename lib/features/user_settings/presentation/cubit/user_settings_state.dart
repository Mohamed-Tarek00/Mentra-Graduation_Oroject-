part of 'user_settings_cubit.dart';

sealed class UserSettingsState extends Equatable {
  const UserSettingsState();

  @override
  List<Object> get props => [];
}

final class UserSettingsInitial extends UserSettingsState {}

final class UserSettingsLoading extends UserSettingsState {}

final class UserSettingsFailure extends UserSettingsState {
  final String errorMessage;

  const UserSettingsFailure(this.errorMessage);

  @override
  List<Object> get props => [errorMessage];
}

final class UserSettingsSuccess extends UserSettingsState {
  final UserSettingsEntity response;

  const UserSettingsSuccess(this.response);
  
  @override
  List<Object> get props => [response];
}
