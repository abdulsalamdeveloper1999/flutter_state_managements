// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:equatable/equatable.dart';

class TodoEntity extends Equatable {
  final String id;
  final String title;
  final bool done;
  final DateTime createdAt;
  final String category;

  const TodoEntity({
    required this.id,
    required this.title,
    required this.done,
    required this.createdAt,
    required this.category,
  });

  @override
  List<Object?> get props => [id, title, done, createdAt, category];

  TodoEntity copyWith({
    String? id,
    String? title,
    bool? done,
    DateTime? createdAt,
    String? category,
  }) {
    return TodoEntity(
      id: id ?? this.id,
      title: title ?? this.title,
      done: done ?? this.done,
      createdAt: createdAt ?? this.createdAt,
      category: category ?? this.category,
    );
  }
}
