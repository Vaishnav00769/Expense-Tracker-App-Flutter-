import 'package:flutter/material.dart';
import 'package:project_third/widgets/chart/chart.dart';
import 'package:project_third/widgets/expenses_list/expense_list.dart';
import 'package:project_third/models/expense.dart';
import 'package:project_third/widgets/new_expense.dart';

class Expenses extends StatefulWidget {
  const Expenses({super.key});
  @override
  State<Expenses> createState() {
    return _ExpensesState();
  }
}

class _ExpensesState extends State<Expenses> {
  final List<Expense> _registeredExpenses = [
    Expense(
      amount: 10,
      date: DateTime.now(),
      title: "Flutter",
      category: Category.work,
    ),
    Expense(
      amount: 69.69,
      date: DateTime.now(),
      title: "Supernatural",
      category: Category.leisure,
    ),
  ];
  void _openAddExpenseOverlay() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => NewExpense(onAddExpense: _addExpense),
    );
  }

  void _addExpense(Expense expense) {
    setState(() {
      _registeredExpenses.add(expense);
    });
  }

  void _removeExpense(Expense expense) {
    final expenseIndex = _registeredExpenses.indexOf(expense);
    setState(() {
      _registeredExpenses.remove(expense);
    });
    ScaffoldMessenger.of(context).clearSnackBars(); 
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(
      duration: const Duration(seconds: 5),
      action: SnackBarAction(
        label: 'Undo', 
        onPressed: (){
          setState(() {
            _registeredExpenses.insert(expenseIndex, expense);
          });
        }
        ),
      content: const Text("Expense deleted"),
      ),
      );
  }

  @override
  Widget build(BuildContext context) {
    Widget mainContent = const Center(
      child: Text("Start Adding expense,No expenses found"),
    );
    if (_registeredExpenses.isNotEmpty) {
      mainContent = ExpenseList(
        expenses: _registeredExpenses,
        onRemoveExpense: _removeExpense,
      );
    }
    return Scaffold(
      appBar: AppBar(
        title: Text("Expense Tracker"),
        actions: [
          IconButton(onPressed: _openAddExpenseOverlay, icon: Icon(Icons.add)),
        ],
      ),
      body: Column(
        children: [
          Chart(expenses: _registeredExpenses), 
          Expanded(child: mainContent),
        ],
      ),
    );
  }
}
