import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../domain/entities/expense.dart';
import '../controllers/expense_controller.dart';

class ExpensePage extends StatefulWidget {
  const ExpensePage({super.key});

  @override
  State<ExpensePage> createState() => _ExpensePageState();
}

class _ExpensePageState extends State<ExpensePage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ExpenseController>().load();
    });
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<ExpenseController>();

    return Scaffold(
      // appBar: AppBar(title: const Text('Expenses')),
      body: Column(
        children: [
          if (vm.loading) const LinearProgressIndicator(),
          Expanded(
            child: vm.items.isEmpty && !vm.loading
                ? const Center(child: Text('No expenses yet. Add one!'))
                : ListView.builder(
                    itemCount: vm.items.length,
                    itemBuilder: (_, i) {
                      final e = vm.items[i];
                      return Dismissible(
                        key: ValueKey(e.id),
                        background: Container(color: Colors.red),
                        onDismissed: (_) => vm.remove(e.id),
                        child: ListTile(
                          title: Text(e.title),
                          subtitle: Text(
                            '${e.amount.toStringAsFixed(2)}  •  ${_fmt(e.date)}',
                          ),
                          onTap: () async {
                            final updated = await _editDialog(context, e);
                            if (updated != null) {
                              await vm.edit(
                                e,
                                title: updated.$1,
                                amount: updated.$2,
                                date: updated.$3,
                              );
                            }
                          },
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final created = await _createDialog(context);
          if (created != null) {
            await vm.add(created.$1, created.$2, created.$3);
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  String _fmt(DateTime d) =>
      '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  // returns (title, amount, date)
  Future<(String, double, DateTime)?> _createDialog(
    BuildContext context,
  ) async {
    final titleCtrl = TextEditingController();
    final amountCtrl = TextEditingController();
    DateTime date = DateTime.now();

    return showDialog<(String, double, DateTime)>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Add Expense'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleCtrl,
              decoration: const InputDecoration(labelText: 'Title'),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: amountCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Amount'),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Text(_fmt(date)),
                const Spacer(),
                TextButton(
                  onPressed: () async {
                    final picked = await showDatePicker(
                      context: context,
                      initialDate: date,
                      firstDate: DateTime(2000),
                      lastDate: DateTime(2100),
                    );
                    if (picked != null) {
                      date = picked;
                      // force rebuild of dialog content
                      (context as Element).markNeedsBuild();
                    }
                  },
                  child: const Text('Pick date'),
                ),
              ],
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              final t = titleCtrl.text.trim();
              final amt = double.tryParse(amountCtrl.text.trim());
              if (t.isEmpty || amt == null) return;
              Navigator.pop(context, (t, amt, date));
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  // returns (title, amount, date)
  Future<(String, double, DateTime)?> _editDialog(
    BuildContext context,
    Expense e,
  ) async {
    final titleCtrl = TextEditingController(text: e.title);
    final amountCtrl = TextEditingController(text: e.amount.toStringAsFixed(2));
    DateTime date = e.date;

    return showDialog<(String, double, DateTime)>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Edit Expense'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleCtrl,
              decoration: const InputDecoration(labelText: 'Title'),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: amountCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Amount'),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Text(_fmt(date)),
                const Spacer(),
                TextButton(
                  onPressed: () async {
                    final picked = await showDatePicker(
                      context: context,
                      initialDate: date,
                      firstDate: DateTime(2000),
                      lastDate: DateTime(2100),
                    );
                    if (picked != null) {
                      date = picked;
                      (context as Element).markNeedsBuild();
                    }
                  },
                  child: const Text('Pick date'),
                ),
              ],
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              final t = titleCtrl.text.trim();
              final amt = double.tryParse(amountCtrl.text.trim());
              if (t.isEmpty || amt == null) return;
              Navigator.pop(context, (t, amt, date));
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }
}
