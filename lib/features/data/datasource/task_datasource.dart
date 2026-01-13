import '../../domain/entities/task.dart';
import '../models/task_model.dart';

abstract class TaskLocalDataSource {
  Future<List<TaskModel>> getCachedTasks();
}

class TaskLocalDataSourceImpl implements TaskLocalDataSource {
  @override
  Future<List<TaskModel>> getCachedTasks() async {
    // Simulate local cache (e.g., Hive/SharedPreferences)
    return [
      TaskModel(id: 1, title: 'Sample Task 1', completed: false),
      TaskModel(id: 2, title: 'Sample Task 2', completed: true),
    ];
  }
}