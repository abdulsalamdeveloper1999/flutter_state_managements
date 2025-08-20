import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_state_managments_and_architectures/riverpod/todo/model/todo.dart';
import 'package:flutter_state_managments_and_architectures/riverpod/todo/provider/todo_provider.dart';

class TodoScreen extends ConsumerStatefulWidget {
  const TodoScreen({super.key});

  @override
  ConsumerState<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends ConsumerState<TodoScreen> {
  final taskController = TextEditingController();

  @override
  void dispose() {
    taskController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = ref.watch(todoNotifierProvider);
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          if (taskController.text.isNotEmpty) {
            final todo = Todo(
              id: DateTime.now().toIso8601String(),
              task: taskController.text.trim(),
              createdAt: DateTime.now(),
            );
            ref.read(todoNotifierProvider.notifier).add(todo);
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text("Successfully added")));

            taskController.clear();
            FocusScope.of(context).unfocus();
          } else {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text("Enter task")));
          }
        },
        child: Icon(Icons.add),
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Header / input area (visual only)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: taskController,
                      decoration: InputDecoration(
                        labelText: 'New todo',
                        hintText: 'Type something…',
                        prefixIcon: Icon(Icons.edit_note),
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                  SizedBox(width: 8),
                  Tooltip(message: 'Add (disabled)'),
                ],
              ),
            ),

            // Divider
            const Divider(height: 1),

            Expanded(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    provider.isEmpty
                        ? Text("Add your first todo")
                        : Expanded(
                            child: ListView.builder(
                              shrinkWrap: true,
                              itemCount: provider.length,
                              itemBuilder: (BuildContext context, int index) {
                                final todo = provider[index];
                                DateTime dateTime = todo.createdAt;
                                String yyyyMmDd = dateTime
                                    .toIso8601String()
                                    .split('T')
                                    .first;

                                return ListTile(
                                  title: Text(todo.task),
                                  subtitle: Text(yyyyMmDd),
                                  trailing: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      IconButton(
                                        onPressed: () {
                                          ref
                                              .read(
                                                todoNotifierProvider.notifier,
                                              )
                                              .update(
                                                todo.id,
                                                "update is wokring",
                                              );
                                        },
                                        icon: Icon(Icons.edit),
                                      ),
                                      IconButton(
                                        onPressed: () {
                                          ref
                                              .read(
                                                todoNotifierProvider.notifier,
                                              )
                                              .remove(todo.id);
                                        },
                                        icon: Icon(Icons.delete),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                          ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
