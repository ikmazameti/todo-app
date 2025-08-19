import 'package:hive/hive.dart';

import '../models/expense_model.dart';

abstract class ExpenseLocalDataSource {
  Future<List<ExpenseModel>> getAll();

  Future<void> put(ExpenseModel model);

  Future<void> delete(String id);
}

class ExpenseLocalDataSourceImpl implements ExpenseLocalDataSource {
  final Box<ExpenseModel> box;

  ExpenseLocalDataSourceImpl(this.box);

  @override
  Future<List<ExpenseModel>> getAll() async => box.values.toList();

  @override
  Future<void> put(ExpenseModel model) async => box.put(model.id, model);

  @override
  Future<void> delete(String id) async => box.delete(id);
}
