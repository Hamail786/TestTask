import 'package:equatable/equatable.dart';

class TaskEntity extends Equatable {
  final int id;
  final String title;
  final bool completed;

  const TaskEntity({
    required this.id,
    required this.title,
    required this.completed,
  });

  @override
  List<Object> get props => [id, title, completed];
}