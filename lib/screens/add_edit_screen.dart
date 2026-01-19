import 'package:flutter/material.dart';
import '../models/expense.dart';

class AddEditScreen extends StatefulWidget {
  final Expense? expense;
  final Function(Expense) onSave;

  AddEditScreen({this.expense, required this.onSave});

  @override
  State<AddEditScreen> createState() => _AddEditScreenState();
}

class _AddEditScreenState extends State<AddEditScreen> {
  final _formKey = GlobalKey<FormState>();
  late String title;
  late String type;
  late String amount;

  @override
  void initState() {
    super.initState();
    title = widget.expense?.title ?? "";
    amount = widget.expense?.amount.toString() ?? "";
    type = widget.expense?.type ?? "EXPENSE";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Add / Edit Transaction")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                initialValue: title,
                decoration: InputDecoration(labelText: "ชื่อรายการ"),
                validator: (v) =>
                    v == null || v.isEmpty ? "กรุณากรอกชื่อรายการ" : null,
                onSaved: (v) => title = v!,
              ),
              TextFormField(
                initialValue: amount,
                decoration: InputDecoration(labelText: "จำนวนเงิน"),
                keyboardType: TextInputType.number,
                validator: (v) {
                  if (v == null || v.isEmpty) return "กรุณากรอกจำนวนเงิน";
                  if (double.tryParse(v) == null) return "ต้องเป็นตัวเลข";
                  return null;
                },
                onSaved: (v) => amount = v!,
              ),
              DropdownButtonFormField(
                value: type,
                items: ["INCOME", "EXPENSE"]
                    .map((e) =>
                        DropdownMenuItem(value: e, child: Text(e)))
                    .toList(),
                onChanged: (v) => type = v!,
              ),
              SizedBox(height: 20),
              ElevatedButton(
                child: Text("Save"),
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    _formKey.currentState!.save();
                    final ex = widget.expense ??
                        Expense(
                          id: DateTime.now().toString(),
                          title: title,
                          amount: double.parse(amount),
                          type: type,
                        );
                    ex.title = title;
                    ex.amount = double.parse(amount);
                    ex.type = type;
                    widget.onSave(ex);
                    Navigator.pop(context);
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
