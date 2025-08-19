import '../../repositories/expense_repository.dart';

class DeleteExpense {
  final ExpenseRepository repo;
  DeleteExpense(this.repo);
  Future<void> call(String id) => repo.delete(id);
}
