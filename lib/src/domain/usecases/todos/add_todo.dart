import '../../entities/todo.dart';
import '../../repositories/todo_repository.dart';

class AddTodo {
  final TodoRepository repo;
  AddTodo(this.repo);

  Future<void> call(String title) async {
    if (title.trim().isEmpty) return; // simple business rule

    final todo = Todo(
      id: DateTime.now().microsecondsSinceEpoch.toString(), // local temp ID
      title: title.trim(),
      completed: false,
    );

    await repo.add(todo);
  }
}
