import 'package:flutter_state_managments_and_architectures/bloc/feature/todos/data/model/todo_model.dart';
import 'package:hive/hive.dart';

abstract class TodoLocalDataSource {
  Future<List<TodoModel>> load();
  Future<void> saveAll(List<TodoModel> items);
}

class TodoLocalDataSourceImpl implements TodoLocalDataSource {
  static const boxName = "todos_box";

  Future<Box<TodoModel>> _openBox() async {
    if (Hive.isBoxOpen(boxName)) {
      return Hive.box<TodoModel>(boxName);
    }
    return Hive.openBox<TodoModel>(boxName);
  }

  @override
  Future<List<TodoModel>> load() async {
    final box = await _openBox();
    return box.values.toList(growable: false);
  }

  @override
  Future<void> saveAll(List<TodoModel> items) async {
    final box = await _openBox();
    // snapshot write: replace the whole list with this new snapshot
    await box.clear();
    // store keyed by id for stability
    for (final item in items) {
      await box.put(item.id, item);
    }
  }
}
