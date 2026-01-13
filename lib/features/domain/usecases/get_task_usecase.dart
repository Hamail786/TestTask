import 'package:dartz/dartz.dart';
import 'package:testtask/core/error/failure.dart';
import 'package:testtask/core/usecases/usecase.dart';
import 'package:testtask/features/domain/entities/task.dart';

import '../repositories/task_repository.dart';



class GetTasks implements UseCase<List<TaskEntity>, NoParams> {
  final TaskRepository repository;

  GetTasks(this.repository);

  @override
  Future<Either<Failure, List<TaskEntity>>> call(NoParams params) async {
    return await repository.getTasks();
  }
}