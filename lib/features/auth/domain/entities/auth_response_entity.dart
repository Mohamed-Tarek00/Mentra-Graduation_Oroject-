import 'package:equatable/equatable.dart';

class AuthResponseEntity extends Equatable {
  final String token;
  final String displayName;
  final String email;
  final String? adhdLevel;

  const AuthResponseEntity({
    required this.token,
    required this.displayName,
    required this.email,
    required this.adhdLevel,
  });

  @override
  List<Object?> get props => [token, displayName, email, adhdLevel];
}
