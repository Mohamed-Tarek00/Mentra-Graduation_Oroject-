
import 'package:mentra/features/auth/domain/entities/reset_password_response_entity.dart';

class ResetPasswordResponseModel {
  final String message;

  const ResetPasswordResponseModel({required this.message});

  factory ResetPasswordResponseModel.fromJson(Map<String, dynamic> json) {
    return ResetPasswordResponseModel(
      message: json['message'] as String? ?? '',
    );
  }
  Map<String, dynamic> toJson() {
    return {'message': message};
  }

  factory ResetPasswordResponseModel.fromEntity(
    ResetPasswordResponseEntity entity,
  ) {
    return ResetPasswordResponseModel(message: entity.message);
  }

  ResetPasswordResponseEntity toEntity() {
    return ResetPasswordResponseEntity(message: message);
  }
}
