import '../../entities/todo.dart';
import '../../repositories/todo_repository.dart';

class UpdateTodo {
  final TodoRepository repo;
  UpdateTodo(this.repo);

  Future<void> call(Todo todo) => repo.update(todo);
}
