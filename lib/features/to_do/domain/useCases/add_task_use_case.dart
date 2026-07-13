import 'package:dartz/dartz.dart';
import 'package:mentra/core/error/failure.dart';
import 'package:mentra/features/to_do/domain/entities/create_task_entity.dart';
import 'package:mentra/features/to_do/domain/entities/task_entity.dart';
import 'package:mentra/features/to_do/domain/repo/to_do_repo.dart';

class AddTaskUseCase {
  final ToDoRepo _toDoRepo;

  AddTaskUseCase(this._toDoRepo);

  Future<Either<Failure, TaskEntity>> call(CreateTaskEntity task) async {
    return _toDoRepo.addTask(task);
  }
}
