import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:testtask/core/error/failure.dart';
import 'package:testtask/core/usecases/usecase.dart';
import 'package:testtask/features/domain/entities/task.dart';
import 'package:testtask/features/domain/usecases/get_task_usecase.dart';

part 'task_event.dart';
part 'task_state.dart';

class TaskBloc extends Bloc<TaskEvent, TaskState> {
  final GetTasks getTasks;

  TaskBloc({required this.getTasks}) : super(TaskInitial()) {
    on<FetchTasks>(_onFetchTasks);
  }

  Future<void> _onFetchTasks(FetchTasks event, Emitter<TaskState> emit) async {
    emit(TaskLoading());
    final result = await getTasks(NoParams());
    result.fold(
      (failure) => emit(TaskError(_mapFailureToMessage(failure))),
      (tasks) => emit(TaskLoaded(tasks)),
    );
  }

  String _mapFailureToMessage(Failure failure) {
    switch (failure.runtimeType) {
      case ServerFailure:
        return 'Server error occurred';
      case CacheFailure:
        return 'Cache error occurred';
      default:
        return 'Unexpected error';
    }
  }
}