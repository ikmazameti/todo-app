import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/todo_controller.dart';

class TodoPage extends StatefulWidget {
  const TodoPage({super.key});

  @override
  State<TodoPage> createState() => _TodoPageState();
}

class _TodoPageState extends State<TodoPage> {
  final _controller = TextEditingController();


  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<TodoController>().load();
    });
  }


  @override
  Widget build(BuildContext context) {
    final vm = context.watch<TodoController>();

    return Scaffold(
      // appBar: AppBar(title: const Text('Todos')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      labelText: 'What do you need to do?',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: () async {
                    final title = _controller.text;
                    if (title.trim().isEmpty) return;
                    await vm.add(title);
                    _controller.clear();
                  },
                  child: const Text('Add'),
                ),
              ],
            ),
          ),
          if (vm.loading) const LinearProgressIndicator(),
          Expanded(
            child: ListView.builder(
              itemCount: vm.items.length,
              itemBuilder: (_, i) {
                final t = vm.items[i];
                return Dismissible(
                  key: ValueKey(t.id),
                  background: Container(color: Colors.red),
                  onDismissed: (_) => vm.remove(t.id),
                  child: ListTile(
                    leading: Checkbox(
                      value: t.completed,
                      onChanged: (_) => vm.toggleCompleted(t),
                    ),
                    title: Text(
                      t.title,
                      style: TextStyle(
                        decoration:
                        t.completed ? TextDecoration.lineThrough : null,
                      ),
                    ),
                    onTap: () async {
                      final newTitle = await _editDialog(context, t.title);
                      if (newTitle != null) {
                        await vm.editTitle(t, newTitle);
                      }
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Future<String?> _editDialog(BuildContext context, String current) async {
    final ctrl = TextEditingController(text: current);
    return showDialog<String>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Edit Todo'),
        content: TextField(controller: ctrl),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          ElevatedButton(onPressed: () => Navigator.pop(context, ctrl.text), child: const Text('Save')),
        ],
      ),
    );
  }
}
