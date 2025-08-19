import 'package:hive/hive.dart';
import '../models/todo_model.dart';

abstract class TodoLocalDataSource {
  Future<List<TodoModel>> getAll();
  Future<void> put(TodoModel model);
  Future<void> delete(String id);
  Future<void> replaceAll(List<TodoModel> list);
}

class TodoLocalDataSourceImpl implements TodoLocalDataSource {
  final Box<TodoModel> box;
  TodoLocalDataSourceImpl(this.box);

  @override
  Future<List<TodoModel>> getAll() async => box.values.toList();

  @override
  Future<void> put(TodoModel model) async => box.put(model.id, model);

  @override
  Future<void> delete(String id) async => box.delete(id);

  @override
  Future<void> replaceAll(List<TodoModel> list) async {
    await box.clear();
    for (final m in list) {
      await box.put(m.id, m);
    }
  }
}

