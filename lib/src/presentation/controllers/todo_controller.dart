import 'package:flutter/foundation.dart';

import '../../domain/entities/todo.dart';
import '../../domain/usecases/todos/add_todo.dart';
import '../../domain/usecases/todos/delete_todo.dart';
import '../../domain/usecases/todos/get_todos.dart';
import '../../domain/usecases/todos/update_todo.dart';

class TodoController extends ChangeNotifier {
  final GetTodos getTodos;
  final AddTodo addTodo;
  final UpdateTodo updateTodo;
  final DeleteTodo deleteTodo;

  TodoController({
    required this.getTodos,
    required this.addTodo,
    required this.updateTodo,
    required this.deleteTodo,
  });

  List<Todo> items = [];
  bool loading = false;

  Future<void> load() async {
    loading = true;
    notifyListeners();
    items = await getTodos();
    loading = false;
    notifyListeners();
  }

  Future<void> add(String title) async {
    await addTodo(title);
    await load();
  }

  Future<void> toggleCompleted(Todo todo) async {
    await updateTodo(todo.copyWith(completed: !todo.completed));
    await load();
  }

  Future<void> editTitle(Todo todo, String newTitle) async {
    await updateTodo(todo.copyWith(title: newTitle));
    await load();
  }

  Future<void> remove(String id) async {
    await deleteTodo(id);
    await load();
  }
}
