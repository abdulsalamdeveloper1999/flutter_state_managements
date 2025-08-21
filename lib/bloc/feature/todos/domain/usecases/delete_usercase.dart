import 'package:flutter_state_managments_and_architectures/bloc/feature/todos/domain/entities/todo.dart';
import 'package:flutter_state_managments_and_architectures/bloc/feature/todos/domain/repostitories/todo_repositores.dart';

class DeleteUsecase {
  final TodoRepositores todoRepositores;

  DeleteUsecase({required this.todoRepositores});

  Future<List<TodoEntity>> call(List<TodoEntity> current, String id) async {
    final next = current.where((todo) => todo.id != id).toList();
    await todoRepositores.saveAll(next);
    return next;
  }
}
