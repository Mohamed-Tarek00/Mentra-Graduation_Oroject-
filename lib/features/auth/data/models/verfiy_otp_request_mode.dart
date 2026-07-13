import 'package:mentra/features/auth/domain/entities/verfiy_otp_request_entity.dart';

class VerfiyOtpRequestMode {
  final String email;
  final String otp;

  VerfiyOtpRequestMode({required this.email, required this.otp});

  factory VerfiyOtpRequestMode.fromJson(Map<String, dynamic> json) {
    return VerfiyOtpRequestMode(
      email: json['email'] as String? ?? '',
      otp: json['otp'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {'email': email, 'otp': otp};
  }

  factory VerfiyOtpRequestMode.fromEntity(VerifyOtpRequestEntity entity) {
    return VerfiyOtpRequestMode(email: entity.email, otp: entity.otp);
  }

  VerifyOtpRequestEntity toEntity() {
    return VerifyOtpRequestEntity(email: email, otp: otp);
  }
}
