import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/todo_model.dart';

const baseUrl = 'https://jsonplaceholder.typicode.com';

abstract class TodoRemoteDataSource {
  Future<List<TodoModel>> fetchTodos({int limit});
  Future<TodoModel> addTodo(TodoModel todo);
  Future<TodoModel> updateTodo(TodoModel todo);
  Future<void> deleteTodo(String id);
}

class TodoRemoteDataSourceImpl implements TodoRemoteDataSource {
  final http.Client client;
  TodoRemoteDataSourceImpl(this.client);

  @override
  Future<List<TodoModel>> fetchTodos({int limit = 50}) async {
    final uri = Uri.parse('$baseUrl/todos?_limit=$limit');
    final res = await client.get(uri);
    if (res.statusCode != 200) {
      throw Exception('GET failed: ${res.statusCode}');
    }

    final List data = jsonDecode(res.body);
    return data
        .map((json) => TodoModel(
      id: (json['id']).toString(),
      title: json['title'] ?? '',
      completed: (json['completed'] ?? false) as bool,
    ))
        .toList();
  }

  @override
  Future<TodoModel> addTodo(TodoModel model) async {
    final uri = Uri.parse('$baseUrl/todos');
    final res = await client.post(
      uri,
      headers: {'Content-Type': 'application/json; charset=UTF-8'},
      body: jsonEncode({
        'userId': 1,
        'title': model.title,
        'completed': model.completed,
      }),
    );

    if (res.statusCode != 201 && res.statusCode != 200) {
      throw Exception('POST failed: ${res.statusCode}');
    }

    final decodedJson = jsonDecode(res.body);
    return TodoModel(
      id: (decodedJson['id'] ?? model.id).toString(),
      title: model.title,
      completed: model.completed,
    );
  }

  @override
  Future<TodoModel> updateTodo(TodoModel todo) async {
    final uri = Uri.parse('$baseUrl/todos/${todo.id}');
    final res = await client.patch(
      uri,
      headers: {'Content-Type': 'application/json; charset=UTF-8'},
      body: jsonEncode({'title': todo.title, 'completed': todo.completed}),
    );
    if (res.statusCode >= 400) {
      throw Exception('PATCH failed: ${res.statusCode}');
    }
    return todo; // server won’t persist, but fake "ok"
  }

  @override
  Future<void> deleteTodo(String id) async {
    final uri = Uri.parse('$baseUrl/todos/$id');
    final res = await client.delete(uri);
    if (res.statusCode >= 400) {
      throw Exception('DELETE failed: ${res.statusCode}');
    }
  }
}
