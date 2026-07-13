import 'package:dartz/dartz.dart';
import 'package:mentra/core/error/failure.dart';
import 'package:mentra/features/to_do/domain/entities/task_entity.dart';
import 'package:mentra/features/to_do/domain/repo/to_do_repo.dart';

class ToggleTaskUseCase {
  final ToDoRepo _toDoRepo;

  ToggleTaskUseCase(this._toDoRepo);

  Future<Either<Failure, TaskEntity>> call(int taskId) async {
    return _toDoRepo.toggleTask(taskId);
  }
}
