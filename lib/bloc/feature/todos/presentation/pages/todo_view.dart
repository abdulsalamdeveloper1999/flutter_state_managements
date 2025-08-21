import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_state_managments_and_architectures/bloc/feature/todos/domain/entities/todo.dart';
import 'package:flutter_state_managments_and_architectures/bloc/feature/todos/presentation/bloc/bloc.dart';
import 'package:flutter_state_managments_and_architectures/bloc/feature/todos/presentation/bloc/event.dart';
import 'package:flutter_state_managments_and_architectures/bloc/feature/todos/presentation/bloc/states.dart';
import 'package:flutter_state_managments_and_architectures/bloc/feature/todos/presentation/widgets/todo_bottomsheet.dart';

class TodoUiPage extends StatelessWidget {
  const TodoUiPage({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text("My Todos"),
          centerTitle: false,
          actions: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0),
              child: Chip(
                label: const Text("Remaining: 0"),
                avatar: const Icon(Icons.checklist, size: 18),
              ),
            ),
          ],
        ),
        body: Column(
          children: [
            const SizedBox(height: 8),
            const _SearchAndFilterBar(),
            const SizedBox(height: 8),
            Expanded(
              child: BlocBuilder<TodoBloc, TodoState>(
                builder: (BuildContext context, state) {
                  if (state.status == TodoStatus.loading) {
                    return CircularProgressIndicator.adaptive();
                  } else if (state.status == TodoStatus.failure) {
                    return Text(state.error ?? 'Error occured');
                  }
                  return state.todos.isEmpty
                      ? Center(child: Text("Add Your Todo"))
                      : ListView.separated(
                          shrinkWrap: true,
                          padding: const EdgeInsets.fromLTRB(12, 4, 12, 96),
                          itemCount: state.todos.length, // placeholder count
                          separatorBuilder: (_, __) =>
                              const SizedBox(height: 8),
                          itemBuilder: (context, index) {
                            final todo = state.todos[index];
                            return _TodoTilePlaceholder(todo);
                          },
                        );
                },
              ),
            ),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              builder: (_) => const AddTodoSheet(),
            );
          },
          child: const Icon(Icons.add),
        ),
        bottomNavigationBar: const _BottomActions(),
      ),
    );
  }
}

class _SearchAndFilterBar extends StatelessWidget {
  const _SearchAndFilterBar();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const TextField(
            decoration: InputDecoration(
              hintText: "Search todos…",
              prefixIcon: Icon(Icons.search),
              border: OutlineInputBorder(),
              isDense: true,
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            children: const [
              ChoiceChip(label: Text("All"), selected: true),
              ChoiceChip(label: Text("Active"), selected: false),
              ChoiceChip(label: Text("Completed"), selected: false),
            ],
          ),
        ],
      ),
    );
  }
}

class _TodoTilePlaceholder extends StatelessWidget {
  final TodoEntity todoEntity;

  const _TodoTilePlaceholder(this.todoEntity);

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 1,
      child: ListTile(
        leading: Checkbox(value: false, onChanged: null), // placeholder
        title: Text(todoEntity.title),
        subtitle: Text(
          "${todoEntity.category}: ${todoEntity.createdAt.day}/${todoEntity.createdAt.month}/${todoEntity.createdAt.year}",
        ),
        trailing: const Icon(Icons.chevron_right),
      ),
    );
  }
}

class _BottomActions extends StatelessWidget {
  const _BottomActions();

  @override
  Widget build(BuildContext context) {
    final pad = MediaQuery.of(context).padding.bottom;
    return SafeArea(
      top: false,
      minimum: EdgeInsets.fromLTRB(12, 12, 12, pad + 12),
      child: Row(
        children: [
          Expanded(
            child: OutlinedButton.icon(
              onPressed: null, // placeholder
              icon: const Icon(Icons.done_all),
              label: const Text("Clear completed"),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: FilledButton.tonalIcon(
              onPressed: () {
                context.read<TodoBloc>().add(TodoClear());
              }, // placeholder
              icon: const Icon(Icons.clear_all),
              label: const Text("Clear all"),
            ),
          ),
        ],
      ),
    );
  }
}
