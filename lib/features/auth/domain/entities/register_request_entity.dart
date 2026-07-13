import 'package:equatable/equatable.dart';

class RegisterRequestEntity extends Equatable {
  final String userName;
  final String displayName;
  final String email;
  final String password;
  final int age;

  const RegisterRequestEntity({
    required this.userName,
    required this.displayName,
    required this.email,
    required this.password,
    required this.age,
  });

  @override
  List<Object?> get props => [
        userName,
        displayName,
        email,
        password,
        age,
      ];
}
