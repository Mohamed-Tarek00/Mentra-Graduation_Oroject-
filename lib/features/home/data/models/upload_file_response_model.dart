import 'package:mentra/features/home/domain/entities/upload_file_response_entity.dart';

class UploadFileResponseModel {
  final int id;
  final String fileName;
  final String uploadedAt;

  const UploadFileResponseModel({
    required this.id,
    required this.fileName,
    required this.uploadedAt,
  });

  factory UploadFileResponseModel.fromJson(Map<String, dynamic> json) {
    return UploadFileResponseModel(
      id: json['id'] as int? ?? 0,
      fileName: json['fileName'] as String? ?? '',
      uploadedAt: json['uploadedAt'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'fileName': fileName, 'uploadedAt': uploadedAt};
  }

  UploadFileResponseEntity toEntity() {
    return UploadFileResponseEntity(
      id: id,
      fileName: fileName,
      uploadedAt: uploadedAt,
    );
  }

  factory UploadFileResponseModel.fromEntity(UploadFileResponseEntity entity) {
    return UploadFileResponseModel(
      id: entity.id,
      fileName: entity.fileName,
      uploadedAt: entity.uploadedAt,
    );
  }
}
