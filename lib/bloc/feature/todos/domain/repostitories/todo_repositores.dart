import 'package:flutter_state_managments_and_architectures/bloc/feature/todos/domain/entities/todo.dart'
    show TodoEntity;

abstract class TodoRepositores {
  Future<List<TodoEntity>> load();
  Future<void> saveAll(List<TodoEntity> todo);
}
