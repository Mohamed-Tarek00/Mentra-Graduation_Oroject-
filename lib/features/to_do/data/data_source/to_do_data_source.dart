import 'package:mentra/core/utils/api_service.dart';
import 'package:mentra/features/to_do/data/models/create_task_model.dart';
import 'package:mentra/features/to_do/data/models/task_model.dart';

abstract class ToDoDataSource {
  Future<TaskModel> addTask(CreateTaskModel task);
  Future<List<TaskModel>> getMyTasks();
  Future<TaskModel> toggleTask(int taskId);
  Future<String> deleteTask(int taskId);
}

class ToDoDataSourceImpl implements ToDoDataSource {
  final ApiService _apiService;

  ToDoDataSourceImpl(this._apiService);

  @override
  Future<TaskModel> addTask(CreateTaskModel task) async {
    final data = task.toJson();
    final response = await _apiService.post(endPoint: 'Todo', data: data);
    return TaskModel.fromJson(response);
  }

@override
  Future<List<TaskModel>> getMyTasks() async {
   
   final response = await _apiService.get(endPoint: 'Todo');

    final data = response.data;

    if (data is! List) {
      throw Exception("Expected List but got ${data.runtimeType}");
    }

    return data.map((e) => TaskModel.fromJson(e)).toList();
  }

  @override
  Future<TaskModel> toggleTask(int taskId) async {
    final response = await _apiService.put(endPoint: 'Todo/$taskId/toggle');

    return TaskModel.fromJson(response);
  }

  @override
  Future<String> deleteTask(int taskId) async {
    final response = await _apiService.delete(endPoint: 'Todo/$taskId');

    return response.data['message'];
  }
}
