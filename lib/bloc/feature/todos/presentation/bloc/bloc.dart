// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:flutter_state_managments_and_architectures/bloc/feature/todos/domain/usecases/clear_todo_usecase.dart';

import 'package:flutter_state_managments_and_architectures/bloc/feature/todos/domain/usecases/delete_usercase.dart';
import 'package:flutter_state_managments_and_architectures/bloc/feature/todos/domain/usecases/toggle_usecase.dart';
import 'package:flutter_state_managments_and_architectures/bloc/feature/todos/domain/usecases/update_usecase.dart';
import 'package:flutter_state_managments_and_architectures/bloc/feature/todos/presentation/bloc/event.dart';
import 'package:flutter_state_managments_and_architectures/bloc/feature/todos/presentation/bloc/states.dart';

import '../../domain/usecases/add_usecase.dart';
import '../../domain/usecases/load_usecase.dart';

class TodoBloc extends Bloc<TodoEvent, TodoState> {
  final ToggleUsecase toggleUsecase;
  final UpdateUsecase updateUsecase;
  final DeleteUsecase deleteUsecase;
  final ClearAllTodoUsecase clearAllTodoUsecase;
  final LoadUsecase loadUsecase;
  final AddUsecase addUsecase;

  TodoBloc({
    required this.toggleUsecase,
    required this.updateUsecase,
    required this.deleteUsecase,
    required this.clearAllTodoUsecase,
    required this.loadUsecase,
    required this.addUsecase,
  }) : super(TodoState.initial()) {
    on<TodosStarted>(_onStarted);
    on<TodoAdded>(_onAdded);
    on<TodoToggle>(_onToggle);
    on<TodoDeleted>(_onTodoDeleted);
    on<TodoUpdate>(_onTodoUpdated);
    on<TodoClear>(_onClearAllTodos);
  }

  FutureOr<void> _onStarted(TodosStarted event, Emitter<TodoState> emit) async {
    emit(state.copyWith(status: TodoStatus.loading, error: null));
    try {
      final next = await loadUsecase.call();
      emit(state.copyWith(todos: next, status: TodoStatus.success));
    } catch (e) {
      emit(state.copyWith(status: TodoStatus.failure, error: e.toString()));
    }
  }

  FutureOr<void> _onAdded(TodoAdded event, Emitter<TodoState> emit) async {
    emit(state.copyWith(status: TodoStatus.loading, error: null));

    try {
      final next = await addUsecase.call(
        state.todos,
        title: event.title,
        category: event.category ?? 'General',
      );
      emit(state.copyWith(todos: next, status: TodoStatus.success));
    } catch (e) {
      emit(state.copyWith(status: TodoStatus.failure, error: e.toString()));
    }
  }

  FutureOr<void> _onToggle(TodoToggle event, Emitter<TodoState> emit) async {
    emit(state.copyWith(status: TodoStatus.loading, error: null));

    try {
      final next = await toggleUsecase.call(state.todos, event.id);
      emit(state.copyWith(todos: next, status: TodoStatus.success));
    } catch (e) {
      emit(state.copyWith(status: TodoStatus.failure, error: e.toString()));
    }
  }

  FutureOr<void> _onTodoDeleted(
    TodoDeleted event,
    Emitter<TodoState> emit,
  ) async {
    emit(state.copyWith(status: TodoStatus.loading, error: null));

    try {
      final next = await deleteUsecase.call(state.todos, event.id);
      emit(state.copyWith(todos: next, status: TodoStatus.success));
    } catch (e) {
      emit(state.copyWith(error: e.toString(), status: TodoStatus.failure));
    }
  }

  FutureOr<void> _onTodoUpdated(
    TodoUpdate event,
    Emitter<TodoState> emit,
  ) async {
    try {
      final next = await updateUsecase.call(
        event.id,
        state.todos,
        title: event.title,
        category: event.category ?? 'General',
      );

      emit(state.copyWith(todos: next, status: TodoStatus.success));
    } catch (e) {
      emit(state.copyWith(error: e.toString(), status: TodoStatus.failure));
    }
  }

  FutureOr<void> _onClearAllTodos(
    TodoClear event,
    Emitter<TodoState> emit,
  ) async {
    emit(state.copyWith(status: TodoStatus.loading, error: null));
    try {
      await clearAllTodoUsecase.call();
      emit(state.copyWith(todos: [], status: TodoStatus.success));
    } catch (e) {
      emit(state.copyWith(error: e.toString(), status: TodoStatus.failure));
    }
  }
}
