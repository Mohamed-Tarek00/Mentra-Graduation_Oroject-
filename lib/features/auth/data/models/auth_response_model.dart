
import 'package:mentra/features/auth/domain/entities/auth_response_entity.dart';

class AuthResponseModel {
  final String token;
  final String displayName;
  final String email;
  final String? adhdLevel;

  const AuthResponseModel({
    required this.token,
    required this.displayName,
    required this.email,
    required this.adhdLevel,
  });

  factory AuthResponseModel.fromJson(Map<String, dynamic> json) {
    return AuthResponseModel(
      token: json['token'] as String? ?? '',
      displayName: json['display_name'] as String? ?? '',
      email: json['email'] as String? ?? '',
      adhdLevel: json['adhdLevel'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'token': token,
      'display_name': displayName,
      'email': email,
      'adhdLevel': adhdLevel,
    };
  }

  AuthResponseEntity toEntity() {
    return AuthResponseEntity(
      token: token,
      displayName: displayName,
      email: email,
      adhdLevel: adhdLevel,
    );
  }

  factory AuthResponseModel.fromEntity(AuthResponseEntity entity) {
    return AuthResponseModel(
      token: entity.token,
      displayName: entity.displayName,
      email: entity.email,
      adhdLevel: entity.adhdLevel,
    );
  }
}
