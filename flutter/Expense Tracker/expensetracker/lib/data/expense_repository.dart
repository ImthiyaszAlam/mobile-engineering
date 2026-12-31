import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../domain/expense.dart';
import 'database.dart';

final databaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});

final expenseRepositoryProvider = Provider<ExpenseRepository>(
  (ref) => ExpenseRepository(ref.watch(databaseProvider)),
);

final expenseListProvider = StreamProvider<List<Expense>>(
  (ref) => ref.watch(expenseRepositoryProvider).watchAll(),
);

class ExpenseRepository {
  ExpenseRepository(this._db);

  final AppDatabase _db;

  Stream<List<Expense>> watchAll() {
    final query = _db.select(_db.expenseEntries)
      ..orderBy([(t) => OrderingTerm.desc(t.date)]);
    return query.watch().map((rows) => rows.map(_toDomain).toList());
  }

  Future<int> add(Expense expense) {
    return _db
        .into(_db.expenseEntries)
        .insert(_toCompanion(expense, includeId: false));
  }

  Future<int> update(Expense expense) {
    return (_db.update(_db.expenseEntries)
          ..where((t) => t.id.equals(expense.id!)))
        .write(_toCompanion(expense, includeId: true));
  }

  Future<int> delete(int id) {
    return (_db.delete(_db.expenseEntries)..where((t) => t.id.equals(id)))
        .go();
  }

  Expense _toDomain(ExpenseEntry row) => Expense(
        id: row.id,
        amount: row.amount,
        category: row.category,
        date: row.date,
        note: row.note,
      );

  ExpenseEntriesCompanion _toCompanion(
    Expense expense, {
    required bool includeId,
  }) {
    return ExpenseEntriesCompanion(
      id: includeId ? Value(expense.id!) : const Value.absent(),
      amount: Value(expense.amount),
      category: Value(expense.category),
      date: Value(expense.date),
      note: Value(expense.note),
    );
  }
}