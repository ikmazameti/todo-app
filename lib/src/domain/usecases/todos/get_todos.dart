import '../../entities/todo.dart';
import '../../repositories/todo_repository.dart';

class GetTodos {
  final TodoRepository repo;
  GetTodos(this.repo);

  Future<List<Todo>> call() => repo.getTodos();
}
