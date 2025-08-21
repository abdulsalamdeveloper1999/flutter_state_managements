import 'package:equatable/equatable.dart';

abstract class TodoEvent extends Equatable {
  const TodoEvent();
  @override
  List<Object?> get props => [];
}

//Load from storate call on startup
class TodosStarted extends TodoEvent {}

//Added a new todo
class TodoAdded extends TodoEvent {
  final String title;
  final String? category;

  const TodoAdded({required this.title, this.category});
  @override
  List<Object?> get props => [title, category];
}

//Added a new todo
class TodoToggle extends TodoEvent {
  final String id;

  const TodoToggle({required this.id});
  @override
  List<Object?> get props => [id];
}

//Added a new todo
class TodoDeleted extends TodoEvent {
  final String id;

  const TodoDeleted({required this.id});
  @override
  List<Object?> get props => [id];
}

/// Edit some fields of an existing todo
class TodoUpdate extends TodoEvent {
  final String id;
  final String? title;
  final String? category;
  const TodoUpdate({required this.id, this.title, this.category});
  @override
  List<Object?> get props => [id, title, category];
}

class TodoClear extends TodoEvent {
  @override
  List<Object?> get props => [];
}

/// Persist current list to storage
class TodoSaved extends TodoEvent {}
