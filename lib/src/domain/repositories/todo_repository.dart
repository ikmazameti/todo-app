import '../entities/todo.dart';

abstract class TodoRepository {
  Future<List<Todo>> getTodos();
  Future<void> add(Todo todo);
  Future<void> update(Todo todo);
  Future<void> delete(String id);
}
