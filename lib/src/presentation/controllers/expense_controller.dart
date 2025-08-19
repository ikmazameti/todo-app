import 'package:flutter/foundation.dart';
import '../../domain/entities/expense.dart';
import '../../domain/usecases/expenses/get_expenses.dart';
import '../../domain/usecases/expenses/add_expense.dart';
import '../../domain/usecases/expenses/update_expense.dart';
import '../../domain/usecases/expenses/delete_expense.dart';

class ExpenseController extends ChangeNotifier {
  final GetExpenses getExpenses;
  final AddExpense addExpense;
  final UpdateExpense updateExpense;
  final DeleteExpense deleteExpense;

  ExpenseController({
    required this.getExpenses,
    required this.addExpense,
    required this.updateExpense,
    required this.deleteExpense,
  });

  List<Expense> items = [];
  bool loading = false;

  Future<void> load() async {
    loading = true; notifyListeners();
    try {
      items = await getExpenses();
    } catch (e) {
      debugPrint('Error loading expenses: $e');
      items = [];
    } finally {
      loading = false; notifyListeners();
    }
  }

  Future<void> add(String title, double amount, DateTime date) async {
    final e = Expense(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      title: title,
      amount: amount,
      date: date,
    );
    await addExpense(e);
    await load();
  }

  Future<void> edit(Expense e, {String? title, double? amount, DateTime? date}) async {
    await updateExpense(e.copyWith(
      title: title ?? e.title,
      amount: amount ?? e.amount,
      date: date ?? e.date,
    ));
    await load();
  }

  Future<void> remove(String id) async {
    await deleteExpense(id);
    await load();
  }
}
