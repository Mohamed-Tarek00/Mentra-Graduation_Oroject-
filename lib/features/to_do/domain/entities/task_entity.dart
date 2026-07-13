import 'package:equatable/equatable.dart';

class TaskEntity extends Equatable{
  final int id;
  final String userId;
  final String title;
  final String description;
  final bool isCompleted;
  final DateTime dueDate;
  final DateTime createdAt;
  final dynamic user;

  const TaskEntity({
    required this.id,
    required this.userId,
    required this.title,
    required this.description,
    required this.isCompleted,
    required this.dueDate,
    required this.createdAt,
    required this.user,
  });

  TaskEntity copyWith({
    int? id,
    String? userId,
    String? title,
    String? description,
    bool? isCompleted,
    DateTime? dueDate,
    DateTime? createdAt,
    dynamic user,
  }) {
    return TaskEntity(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      title: title ?? this.title,
      description: description ?? this.description,
      isCompleted: isCompleted ?? this.isCompleted,
      dueDate: dueDate ?? this.dueDate,
      createdAt: createdAt ?? this.createdAt,
      user: user ?? this.user,
    );
  }
  
  @override
  List<Object?> get props => [id,userId,title,description,isCompleted,dueDate,createdAt,user];
}
