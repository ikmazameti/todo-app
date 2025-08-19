import '../../entities/expense.dart';
import '../../repositories/expense_repository.dart';

class UpdateExpense {
  final ExpenseRepository repo;
  UpdateExpense(this.repo);
  Future<void> call(Expense e) => repo.update(e);
}
