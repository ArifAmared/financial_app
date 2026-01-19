class Expense {
  final String id;
  String title;
  double amount;
  String type; // INCOME / EXPENSE

  Expense({
    required this.id,
    required this.title,
    required this.amount,
    required this.type,
  });
}
