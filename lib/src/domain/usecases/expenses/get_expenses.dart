import '../../entities/expense.dart';
import '../../repositories/expense_repository.dart';

class GetExpenses {
  final ExpenseRepository repo;
  GetExpenses(this.repo);
  Future<List<Expense>> call() => repo.getAll();
}
