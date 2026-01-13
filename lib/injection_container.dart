import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:testtask/features/data/datasource/task_datasource.dart';
import 'package:testtask/features/data/datasource/task_remote_datasource.dart';
import 'package:testtask/features/data/repositories/task_repository_impl.dart';
import 'package:testtask/features/domain/repositories/task_repository.dart';
import 'package:testtask/features/domain/usecases/get_task_usecase.dart';
import 'package:testtask/features/presentation/bloc/task_bloc.dart';
final sl = GetIt.instance;

@InjectableInit() // Optional: Only if you're using injectable_generator
Future<void> init() async {
  // Data sources
  sl.registerLazySingleton<TaskLocalDataSource>(() => TaskLocalDataSourceImpl());
  sl.registerLazySingleton<TaskRemoteDataSource>(() => TaskRemoteDataSourceImpl());

  // Repository
  sl.registerLazySingleton<TaskRepository>(() => TaskRepositoryImpl(
        localDataSource: sl(),
        remoteDataSource: sl(),
      ));

  // Use cases
  sl.registerLazySingleton(() => GetTasks(sl()));

  // BLoC (register as factory for fresh instances)
  sl.registerFactory(() => TaskBloc(getTasks: sl()));
}