// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter_state_managments_and_architectures/bloc/feature/todos/data/datasource/todo_local_data_source.dart';
import 'package:flutter_state_managments_and_architectures/bloc/feature/todos/data/model/todo_model.dart';
import 'package:flutter_state_managments_and_architectures/bloc/feature/todos/domain/entities/todo.dart'
    show TodoEntity;
import 'package:flutter_state_managments_and_architectures/bloc/feature/todos/domain/repostitories/todo_repositores.dart';

class TodoRepositoryImpl implements TodoRepositores {
  final TodoLocalDataSource dataSource;
  TodoRepositoryImpl({required this.dataSource});

  @override
  Future<List<TodoEntity>> load() async {
    final data = await dataSource.load();
    // this returns List<Todo>, async wraps it into Future<List<Todo>>
    return data.map((e) => e.toEntity()).toList(growable: false);
  }

  @override
  Future<void> saveAll(List<TodoEntity> todo) async {
    final newItems = todo
        .map((e) => TodoModel.fromEntity(e))
        .toList(growable: false);
    await dataSource.saveAll(newItems);
  }
}
