import 'package:testtask/core/error/exception.dart';


import '../models/task_model.dart';


abstract class TaskRemoteDataSource {
  Future<List<TaskModel>> getTasksFromServer();
}

class TaskRemoteDataSourceImpl implements TaskRemoteDataSource {
  @override
  Future<List<TaskModel>> getTasksFromServer() async {
    // Simulate API call (replace with http)
    await Future.delayed(const Duration(seconds: 1));
    throw const ServerException('Server error for demo');
  }
}