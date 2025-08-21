// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter_state_managments_and_architectures/bloc/feature/todos/domain/entities/todo.dart';
import 'package:flutter_state_managments_and_architectures/bloc/feature/todos/domain/repostitories/todo_repositores.dart';

class UpdateUsecase {
  TodoRepositores todoRepositores;
  UpdateUsecase({required this.todoRepositores});

  Future<List<TodoEntity>> call(
    String id,
    List<TodoEntity> current, {

    String? title,
    String? category,
  }) async {
    final next = current
        .map(
          (todo) => todo.id == id
              ? todo.copyWith(title: title, category: category)
              : todo,
        )
        .toList();

    await todoRepositores.saveAll(next);
    return next;
  }
}
