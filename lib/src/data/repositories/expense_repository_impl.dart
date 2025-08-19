import '../../domain/entities/expense.dart';
import '../../domain/repositories/expense_repository.dart';
import '../datasources/expense_local_data_source.dart';
import '../models/expense_model.dart';

class ExpenseRepositoryImpl implements ExpenseRepository {
  final ExpenseLocalDataSource local;

  ExpenseRepositoryImpl(this.local);

  @override
  Future<void> add(Expense expense) =>
      local.put(ExpenseModel.fromEntity(expense));

  @override
  Future<void> update(Expense expense) =>
      local.put(ExpenseModel.fromEntity(expense));

  @override
  Future<void> delete(String id) => local.delete(id);

  @override
  Future<List<Expense>> getAll() async {
    final models = await local.getAll();
    return models.map((m) => m.toEntity()).toList();
  }
}
