import 'package:dartz/dartz.dart';
import 'package:mentra/core/error/failure.dart';
import 'package:mentra/features/to_do/domain/repo/to_do_repo.dart';

class DeleteTaskUseCase {
  final ToDoRepo _toDoRepo;

  DeleteTaskUseCase(this._toDoRepo);

  Future<Either<Failure, String>> call(int taskId) {
    return _toDoRepo.deleteTask(taskId);
  }
}
