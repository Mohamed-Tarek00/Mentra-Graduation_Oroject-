import 'package:dartz/dartz.dart';
import 'package:mentra/core/error/failure.dart';
import 'package:mentra/features/to_do/domain/entities/create_task_entity.dart';
import 'package:mentra/features/to_do/domain/entities/task_entity.dart';

abstract class ToDoRepo {
  Future<Either<Failure, TaskEntity>> addTask(CreateTaskEntity task);
  Future<Either<Failure, List<TaskEntity>>> getMyTasks();
  Future<Either<Failure, TaskEntity>> toggleTask(int taskId);
  Future<Either<Failure, String>> deleteTask(int taskId);
}
