import 'package:hive/hive.dart';
import '../../domain/entities/todo.dart';

part 'todo_model.g.dart';

@HiveType(typeId: 2)
class TodoModel extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String title;

  @HiveField(2)
  bool completed;

  TodoModel({
    required this.id,
    required this.title,
    required this.completed,
  });

  factory TodoModel.fromEntity(Todo e) => TodoModel(
    id: e.id,
    title: e.title,
    completed: e.completed,
  );

  Todo toEntity() => Todo(id: id, title: title, completed: completed);

  TodoModel copyWith({String? title, bool? completed}) {
    return TodoModel(
      id: id,
      title: title ?? this.title,
      completed: completed ?? this.completed,
    );
  }
}
