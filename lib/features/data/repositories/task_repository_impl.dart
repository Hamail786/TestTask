import 'package:dartz/dartz.dart';
import 'package:testtask/core/error/exception.dart';
import 'package:testtask/core/error/failure.dart';
import 'package:testtask/features/data/datasource/task_datasource.dart';
import 'package:testtask/features/data/datasource/task_remote_datasource.dart';
import 'package:testtask/features/domain/repositories/task_repository.dart';

import '../../domain/entities/task.dart';



class TaskRepositoryImpl implements TaskRepository {
  final TaskLocalDataSource localDataSource;
  final TaskRemoteDataSource remoteDataSource;

  TaskRepositoryImpl({
    required this.localDataSource,
    required this.remoteDataSource,
  });

  @override
  Future<Either<Failure, List<TaskEntity>>> getTasks() async {
    try {
      final remoteTasks = await remoteDataSource.getTasksFromServer();
      // Cache them if successful (omitted for brevity)
      return Right(remoteTasks);
    } on ServerException {
      return Left(ServerFailure('Server failure'));
    } catch (e) {
      // Fallback to cache
      try {
        final localTasks = await localDataSource.getCachedTasks();
        return Right(localTasks);
      } on CacheException {
        return Left(CacheFailure('Cache failure'));
      }
    }
  }
}