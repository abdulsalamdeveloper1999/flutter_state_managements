import 'package:flutter_state_managments_and_architectures/riverpod/todo/model/todo.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'todo_provider.g.dart';

@riverpod
class TodoNotifier extends _$TodoNotifier {
  @override
  List<Todo> build() => [];

  void add(Todo todo) {
    state = [...state, todo];
  }

  void update(String id, String task) {
    state = state.map((todo) {
      if (task.isNotEmpty) {
        return todo.copyWith(task: task, createdAt: DateTime.now());
      }
      return todo;
    }).toList();
  }

  void remove(String id) {
    state = state.where((todo) => todo.id != id).toList();
  }
}
