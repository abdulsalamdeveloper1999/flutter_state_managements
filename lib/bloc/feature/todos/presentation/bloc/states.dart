// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:equatable/equatable.dart';

import 'package:flutter_state_managments_and_architectures/bloc/feature/todos/domain/entities/todo.dart';

enum TodoStatus { initial, loading, success, failure, saving }

class TodoState extends Equatable {
  final List<TodoEntity> todos;
  final TodoStatus status;
  final String? error;
  const TodoState({required this.todos, required this.status, this.error});

  factory TodoState.initial() =>
      TodoState(todos: [], status: TodoStatus.initial);

  TodoState copyWith({
    List<TodoEntity>? todos,
    TodoStatus? status,
    String? error,
  }) {
    return TodoState(
      todos: todos ?? this.todos,
      status: status ?? this.status,
      error: error ?? this.error,
    );
  }

  @override
  List<Object?> get props => [todos, status, error];
}
