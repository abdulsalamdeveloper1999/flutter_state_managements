// ignore_for_file: public_member_api_docs, sort_constructors_first
class Todo {
  String id;
  String task;
  DateTime createdAt;
  Todo({required this.id, required this.task, required this.createdAt});

  Todo copyWith({String? id, String? task, DateTime? createdAt}) {
    return Todo(
      id: id ?? this.id,
      task: task ?? this.task,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
