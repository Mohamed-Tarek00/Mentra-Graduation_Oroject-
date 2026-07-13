import 'package:dartz/dartz.dart';
import 'package:mentra/core/error/failure.dart';
import 'package:mentra/features/to_do/domain/entities/task_entity.dart';
import 'package:mentra/features/to_do/domain/repo/to_do_repo.dart';

class GetMyTasksUseCase {
  final ToDoRepo _toDoRepo;

  GetMyTasksUseCase(this._toDoRepo);

  Future<Either<Failure, List<TaskEntity>>> call() async {
    return _toDoRepo.getMyTasks();
  }
}
