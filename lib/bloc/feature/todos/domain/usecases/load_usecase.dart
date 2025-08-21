// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter_state_managments_and_architectures/bloc/feature/todos/domain/entities/todo.dart';
import 'package:flutter_state_managments_and_architectures/bloc/feature/todos/domain/repostitories/todo_repositores.dart';

class LoadUsecase {
  final TodoRepositores todoRepositores;
  LoadUsecase({required this.todoRepositores});

  Future<List<TodoEntity>> call() => todoRepositores.load();
}
