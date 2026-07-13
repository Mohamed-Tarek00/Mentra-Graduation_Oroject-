
import 'package:mentra/features/auth/domain/entities/reset_password_request_entity.dart';

class ResetPasswordRequestModel {
  final String email;
  final String newPassword;

  const ResetPasswordRequestModel({
    required this.email,
    required this.newPassword,
  });

  factory ResetPasswordRequestModel.fromJson(Map<String, dynamic> json) {
    return ResetPasswordRequestModel(
      email: json['email'] as String? ?? '',
      newPassword: json['newPassword'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {'email': email, 'newPassword': newPassword};
  }

  factory ResetPasswordRequestModel.fromEntity(
    ResetPasswordRequestEntity entity,
  ) {
    return ResetPasswordRequestModel(
      email: entity.email,
      newPassword: entity.newPassword,
    );
  }

  ResetPasswordRequestEntity toEntity() {
    return ResetPasswordRequestEntity(email: email, newPassword: newPassword);
  }
}
