import 'package:get_it/get_it.dart';
import 'package:hive/hive.dart';
import 'package:http/http.dart' as http;
import 'package:todo/src/domain/usecases/posts/add_post.dart';

import '../data/datasources/expense_local_data_source.dart';
// Todos
import '../data/datasources/post_remote_data_source.dart';
import '../data/datasources/todo_local_data_source.dart';
// Expenses
import '../data/datasources/todo_remote_data_source.dart';
import '../data/models/expense_model.dart';
import '../data/models/todo_model.dart';
import '../data/repositories/expense_repository_impl.dart';
import '../data/repositories/post_repository_impl.dart';
import '../data/repositories/todo_repository_impl.dart';
import '../domain/repositories/expense_repository.dart';
import '../domain/repositories/post_repository.dart';
import '../domain/repositories/todo_repository.dart';
import '../domain/usecases/expenses/add_expense.dart';
import '../domain/usecases/expenses/delete_expense.dart';
import '../domain/usecases/expenses/get_expenses.dart';
import '../domain/usecases/expenses/update_expense.dart';
import '../domain/usecases/posts/delete_post.dart';
import '../domain/usecases/posts/get_posts.dart';
import '../domain/usecases/todos/add_todo.dart';
import '../domain/usecases/todos/delete_todo.dart';
import '../domain/usecases/todos/get_todos.dart';
import '../domain/usecases/todos/update_todo.dart';
import '../presentation/controllers/expense_controller.dart';
import '../presentation/controllers/post_controller.dart';
import '../presentation/controllers/todo_controller.dart';

final sl = GetIt.instance;

Future<void> initDependencies() async {
  // =======================
  // Hive boxes
  // =======================
  final todoBox = await Hive.openBox<TodoModel>('todos');
  final expenseBox = await Hive.openBox<ExpenseModel>('expenses');

  sl.registerLazySingleton<Box<TodoModel>>(() => todoBox);
  sl.registerLazySingleton<Box<ExpenseModel>>(() => expenseBox);

  // =======================
  // Data sources
  // =======================
  sl.registerLazySingleton<TodoLocalDataSource>(
    () => TodoLocalDataSourceImpl(sl<Box<TodoModel>>()),
  );
  sl.registerLazySingleton<http.Client>(() => http.Client());
  sl.registerLazySingleton<ExpenseLocalDataSource>(
    () => ExpenseLocalDataSourceImpl(sl<Box<ExpenseModel>>()),
  );

  sl.registerLazySingleton<TodoRemoteDataSource>(
    () => TodoRemoteDataSourceImpl(sl<http.Client>()),
  );

  // =======================
  // Repositories (register to interfaces)
  // =======================
  sl.registerLazySingleton<TodoRepository>(
    () => TodoRepositoryImpl(sl(), sl()),
  );
  sl.registerLazySingleton<ExpenseRepository>(
    () => ExpenseRepositoryImpl(sl<ExpenseLocalDataSource>()),
  );

  // =======================
  // Use cases
  // =======================
  sl.registerLazySingleton(() => GetTodos(sl()));
  sl.registerLazySingleton(() => AddTodo(sl()));
  sl.registerLazySingleton(() => UpdateTodo(sl()));
  sl.registerLazySingleton(() => DeleteTodo(sl()));

  sl.registerLazySingleton(() => GetExpenses(sl()));
  sl.registerLazySingleton(() => AddExpense(sl()));
  sl.registerLazySingleton(() => UpdateExpense(sl()));
  sl.registerLazySingleton(() => DeleteExpense(sl()));

  // =======================
  // Controllers
  // =======================
  sl.registerFactory(
    () => TodoController(
      getTodos: sl(),
      addTodo: sl(),
      updateTodo: sl(),
      deleteTodo: sl(),
    ),
  );

  sl.registerFactory(
    () => ExpenseController(
      getExpenses: sl(),
      addExpense: sl(),
      updateExpense: sl(),
      deleteExpense: sl(),
    ),
  );

  // =======================
  // Posts
  // =======================
  sl.registerLazySingleton<PostRemoteDataSource>(
    () => PostRemoteDataSourceImpl(sl<http.Client>()),
  );

  sl.registerLazySingleton<PostRepository>(
    () => PostRepositoryImpl(sl<PostRemoteDataSource>()),
  );

  sl.registerLazySingleton(() => GetPosts(sl()));
  sl.registerLazySingleton(() => AddPost(sl()));
  sl.registerLazySingleton(() => DeletePost(sl()));

  sl.registerFactory(() => PostController(getPosts: sl(), addPost: sl()));
}
