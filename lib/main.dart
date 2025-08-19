import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';
import 'package:todo/src/presentation/controllers/post_controller.dart';
import 'package:todo/src/presentation/pages/post_page.dart';

import 'src/data/models/expense_model.dart';
import 'src/data/models/todo_model.dart';
import 'src/di/dependencies.dart';
import 'src/presentation/controllers/expense_controller.dart';
import 'src/presentation/controllers/todo_controller.dart';
import 'src/presentation/pages/expense_page.dart';
import 'src/presentation/pages/todo_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();
  Hive.registerAdapter(TodoModelAdapter());
  Hive.registerAdapter(ExpenseModelAdapter());

  await initDependencies();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => sl<TodoController>()),
        ChangeNotifierProvider(create: (_) => sl<ExpenseController>()),
        ChangeNotifierProvider(create: (_) => sl<PostController>()),
      ],
      child: MaterialApp(
        title: 'Clean Todo & Expenses',
        theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.blue),
        home: const _HomeTabs(),
      ),
    );
  }
}

class _HomeTabs extends StatelessWidget {
  const _HomeTabs({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Todos & Expenses'),
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.checklist), text: 'Todos'),
              Tab(icon: Icon(Icons.checklist), text: 'Post'),
              Tab(icon: Icon(Icons.attach_money), text: 'Expenses'),
            ],
          ),
        ),
        body: const TabBarView(children: [TodoPage(), PostPage(), ExpensePage()]),
      ),
    );
  }
}
