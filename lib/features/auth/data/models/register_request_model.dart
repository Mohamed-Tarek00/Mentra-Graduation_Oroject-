
import 'package:mentra/features/auth/domain/entities/register_request_entity.dart';

class RegisterRequestModel {
  final String userName;
  final String displayName;
  final String email;
  final String password;
  final int age;

  const RegisterRequestModel({
    required this.userName,
    required this.displayName,
    required this.email,
    required this.password,
    required this.age,
  });

  factory RegisterRequestModel.fromJson(Map<String, dynamic> json) {
    return RegisterRequestModel(
      userName: json['UserName'] as String? ?? '',
      displayName: json['displayName'] as String? ?? '',
      email: json['email'] as String? ?? '',
      password: json['password'] as String? ?? '',
      age: (json['age'] as num?)?.toInt() ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'UserName': userName,
      'displayName': displayName,
      'email': email,
      'password': password,
      'age': age,
    };
  }

  factory RegisterRequestModel.fromEntity(RegisterRequestEntity entity) {
    return RegisterRequestModel(
      userName: entity.userName,
      displayName: entity.displayName,
      email: entity.email,
      password: entity.password,
      age: entity.age,
    );
  }

  RegisterRequestEntity toEntity() {
    return RegisterRequestEntity(
      userName: userName,
      displayName: displayName,
      email: email,
      password: password,
      age: age,
    );
  }
}
