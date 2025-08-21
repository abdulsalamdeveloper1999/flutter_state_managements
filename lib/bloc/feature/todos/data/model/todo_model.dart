// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter_state_managments_and_architectures/bloc/feature/todos/domain/entities/todo.dart';
import 'package:hive/hive.dart';

part 'todo_model.g.dart';

@HiveType(typeId: 1)
class TodoModel extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String title;

  @HiveField(2)
  bool done;

  @HiveField(3)
  DateTime createdAt;

  @HiveField(4)
  String category;
  TodoModel({
    required this.id,
    required this.title,
    required this.done,
    required this.createdAt,
    required this.category,
  });

  factory TodoModel.fromEntity(TodoEntity e) => TodoModel(
    id: e.id,
    title: e.title,
    done: e.done,
    createdAt: e.createdAt,
    category: e.category,
  );

  TodoEntity toEntity() => TodoEntity(
    id: id,
    title: title,
    done: done,
    createdAt: createdAt,
    category: category,
  );
}
