
import 'package:mentra/features/to_do/domain/entities/create_task_entity.dart';

class CreateTaskModel {
  final String title;
  final String description;
  final DateTime dueDate;

  const CreateTaskModel({
    required this.title,
    required this.description,
    required this.dueDate,
  });

  factory CreateTaskModel.fromJson(Map<String, dynamic> json) {
    return CreateTaskModel(
      title: json['title'] as String? ?? '',
      description: json['description'] as String? ?? '',
      dueDate: DateTime.tryParse(json['dueDate'] ?? '') ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'description': description,
      'dueDate': dueDate.toUtc().toIso8601String(),
    };
  }

  CreateTaskEntity toEntity() {
    return CreateTaskEntity(title: title, description: description, dueDate: dueDate);
  }

  factory CreateTaskModel.fromEntity(CreateTaskEntity entity) {
    return CreateTaskModel(
      title: entity.title,
      description: entity.description,
      dueDate: entity.dueDate,
    );
  }
}
