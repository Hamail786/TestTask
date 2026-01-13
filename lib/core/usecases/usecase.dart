import 'package:dartz/dartz.dart';
import 'package:testtask/core/error/failure.dart';


abstract class UseCase<Type, Params> {
  Future<Either<Failure, Type>> call(Params params);
}

class NoParams {}