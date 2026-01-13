import 'package:dartz/dartz.dart';
import 'package:testtask/core/error/failure.dart';
import 'package:testtask/features/domain/entities/task.dart';



abstract class TaskRepository {
  Future<Either<Failure, List<TaskEntity>>> getTasks();
}