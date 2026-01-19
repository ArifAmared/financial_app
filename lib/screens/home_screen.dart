import 'package:flutter/material.dart';
import '../models/expense.dart';
import 'add_edit_screen.dart';
import 'summary_screen.dart';

class HomeScreen extends StatefulWidget {
  final VoidCallback onToggleTheme;

  HomeScreen({required this.onToggleTheme});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  List<Expense> expenses = [];
  String search = "";
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller =
        AnimationController(vsync: this, duration: Duration(milliseconds: 200));
    _controller.forward();
  }

  @override
  Widget build(BuildContext context) {
    final filtered = expenses
        .where((e) => e.title.toLowerCase().contains(search.toLowerCase()))
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: Text("Daily Expense Tracker"),
        actions: [
          IconButton(
            icon: Icon(Icons.dark_mode),
            onPressed: widget.onToggleTheme,
          ),
          IconButton(
            icon: Icon(Icons.bar_chart),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => SummaryScreen(expenses: expenses),
                ),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          TextField(
            decoration: InputDecoration(
              hintText: "Search...",
              prefixIcon: Icon(Icons.search),
            ),
            onChanged: (v) => setState(() => search = v),
          ),
          Expanded(
            child: ReorderableListView(
              onReorder: (oldIndex, newIndex) {
                setState(() {
                  if (newIndex > oldIndex) newIndex--;
                  final item = expenses.removeAt(oldIndex);
                  expenses.insert(newIndex, item);
                });
              },
              children: filtered.map((e) {
                return Dismissible(
                  key: ValueKey(e.id),
                  background: Container(
                    color: Colors.green,
                    alignment: Alignment.centerLeft,
                    padding: EdgeInsets.only(left: 20),
                    child: Icon(Icons.edit),
                  ),
                  secondaryBackground: Container(
                    color: Colors.red,
                    alignment: Alignment.centerRight,
                    padding: EdgeInsets.only(right: 20),
                    child: Icon(Icons.delete),
                  ),
                  confirmDismiss: (dir) async {
                    if (dir == DismissDirection.endToStart) {
                      setState(() => expenses.remove(e));
                      return true;
                    } else {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => AddEditScreen(
                            expense: e,
                            onSave: (ex) => setState(() {}),
                          ),
                        ),
                      );
                      return false;
                    }
                  },
                  child: ListTile(
                    title: Text(e.title),
                    subtitle: Text("${e.amount} บาท"),
                    trailing: Text(e.type),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
      floatingActionButton: ScaleTransition(
        scale: _controller,
        child: FloatingActionButton(
          child: Icon(Icons.add),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => AddEditScreen(
                  onSave: (ex) => setState(() => expenses.add(ex)),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
