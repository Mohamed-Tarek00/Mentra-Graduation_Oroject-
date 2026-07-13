import 'package:dartz/dartz.dart';
import 'package:mentra/core/error/failure.dart';
import 'package:mentra/core/utils/handle_request.dart';
import 'package:mentra/features/to_do/data/data_source/to_do_data_source.dart';
import 'package:mentra/features/to_do/data/models/create_task_model.dart';
import 'package:mentra/features/to_do/domain/entities/create_task_entity.dart';
import 'package:mentra/features/to_do/domain/entities/task_entity.dart';
import 'package:mentra/features/to_do/domain/repo/to_do_repo.dart';

class ToDoRepoImpl implements ToDoRepo {
  final ToDoDataSource _dataSource;

  ToDoRepoImpl(this._dataSource);

  @override
  Future<Either<Failure, TaskEntity>> addTask(CreateTaskEntity task) {
    final model = CreateTaskModel.fromEntity(task);
    return handleRequest(
      request: () async {
        final responseModel = await _dataSource.addTask(model);
        return responseModel.toEntity();
      },
    );
  }

  @override
  Future<Either<Failure, List<TaskEntity>>> getMyTasks() {
    return handleRequest(
      request: () async {
        final tasksModels = await _dataSource.getMyTasks();
        return tasksModels.map((tasks) => tasks.toEntity()).toList();
      },
    );
  }

  @override
  Future<Either<Failure, TaskEntity>> toggleTask(int taskId) {
    return handleRequest(
      request: () async {
        final responseModel = await _dataSource.toggleTask(taskId);
        return responseModel.toEntity();
      },
    );
  }

  @override
  Future<Either<Failure, String>> deleteTask(int taskId) {
    return handleRequest(
      request: () async {
        return _dataSource.deleteTask(taskId);
      },
    );
  }
}
