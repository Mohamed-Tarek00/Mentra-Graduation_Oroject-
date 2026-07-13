import 'package:equatable/equatable.dart';

class UploadFileResponseEntity extends Equatable {
  final int id;
  final String fileName;
  final String uploadedAt;

  const UploadFileResponseEntity({
    required this.id,
    required this.fileName,
    required this.uploadedAt,
  });

  @override
  List<Object?> get props => [id, fileName, uploadedAt];
}
