import '../../domain/entities/todo.dart';
import '../../domain/repositories/todo_repository.dart';
import '../datasources/todo_local_data_source.dart';
import '../datasources/todo_remote_data_source.dart';
import '../models/todo_model.dart';

class TodoRepositoryImpl implements TodoRepository {
  final TodoLocalDataSource local;
  final TodoRemoteDataSource remote;

  TodoRepositoryImpl(this.local, this.remote);

  @override
  Future<void> update(Todo todo) async {
    final model = TodoModel(
      id: todo.id,
      title: todo.title,
      completed: todo.completed,
    );
    try {
      await remote.updateTodo(model);
    } finally {
      await local.put(model);
    }
  }

  @override
  Future<void> delete(String id) async {
    try {
      await remote.deleteTodo(id);
    } finally {
      await local.delete(id);
    }
  }

  @override
  Future<void> add(Todo t) async {
    final model = TodoModel(id: t.id, title: t.title, completed: t.completed);
    try {
      final created = await remote.addTodo(model);
      await local.put(created);
    } catch (_) {
      await local.put(model);
    }
  }

  @override
  Future<List<Todo>> getTodos() async {
    try {
      final models = await remote.fetchTodos(limit: 50);
      await local.replaceAll(models); // refresh cache
      return models.map((m) => m.toEntity()).toList();
    } catch (_) {
      // offline fallback
      final cached = await local.getAll();
      return cached.map((m) => m.toEntity()).toList();
    }
  }
}
