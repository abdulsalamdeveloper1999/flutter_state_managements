// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter_state_managments_and_architectures/bloc/feature/todos/domain/entities/todo.dart';
import 'package:flutter_state_managments_and_architectures/bloc/feature/todos/domain/repostitories/todo_repositores.dart';

class AddUsecase {
  TodoRepositores todoRepositores;
  AddUsecase({required this.todoRepositores});

  Future<List<TodoEntity>> call(
    List<TodoEntity> curentTodos, {
    required String title,
    String category = "General",
  }) async {
    final todo = TodoEntity(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      title: title,
      done: false,
      createdAt: DateTime.now(),
      category: category,
    );

    final next = [...curentTodos, todo];

    await todoRepositores.saveAll(next);

    return next;
  }
}
