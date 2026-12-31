
class Expense {
  final int? id;
  final double amount;
  final String category;
  final DateTime date;
  final String? note;

  const Expense({
    this.id,
    required this.amount,
    required this.category,
    required this.date,
    this.note,
  });

  Expense copyWith({
    int? id,
    double? amount,
    String? category,
    DateTime? date,
    String? note,
  }) {
    return Expense(
      id: id ?? this.id,
      amount: amount ?? this.amount,
      category: category ?? this.category,
      date: date ?? this.date,
      note: note ?? this.note,
    );
  }


}