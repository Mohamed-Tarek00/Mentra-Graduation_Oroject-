part of 'app_cubit.dart';

enum AppStatus { initial, loading, authenticated, unauthenticated, error }

class AppState extends Equatable {
  final AppStatus status;
  final UserEntity? user;
  final UserSettingsEntity? settings;
  final String? token;
  final String? errorMessage;

  const AppState({
    required this.status,
    this.user,
    this.settings,
    this.token,
    this.errorMessage,
  });

  factory AppState.initial() {
    return const AppState(status: AppStatus.initial);
  }

  AppState copyWith({
    AppStatus? status,
    UserEntity? user,
    UserSettingsEntity? settings,
    String? token,
    String? errorMessage,
  }) {
    return AppState(
      status: status ?? this.status,
      user: user ?? this.user,
      settings: settings ?? this.settings,
      token: token ?? this.token,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, user, settings, token, errorMessage];
}
