import 'package:flutter/material.dart';
import '../models/expense.dart';

class SummaryScreen extends StatelessWidget {
  final List<Expense> expenses;

  SummaryScreen({required this.expenses});

  @override
  Widget build(BuildContext context) {
    double income = expenses
        .where((e) => e.type == "INCOME")
        .fold(0, (sum, e) => sum + e.amount);

    double expense = expenses
        .where((e) => e.type == "EXPENSE")
        .fold(0, (sum, e) => sum + e.amount);

    return Scaffold(
      appBar: AppBar(title: Text("Summary")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("รายรับรวม: $income บาท"),
            Text("รายจ่ายรวม: $expense บาท"),
            Divider(),
            Text("คงเหลือ: ${income - expense} บาท"),
          ],
        ),
      ),
    );
  }
}
