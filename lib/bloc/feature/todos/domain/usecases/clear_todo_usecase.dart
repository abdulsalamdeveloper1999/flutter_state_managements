// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter_state_managments_and_architectures/bloc/feature/todos/domain/repostitories/todo_repositores.dart';

class ClearAllTodoUsecase {
  TodoRepositores todoRepositores;
  ClearAllTodoUsecase({required this.todoRepositores});

  Future<void> call() async {
    await todoRepositores.saveAll([]);
  }
}
