import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ExpenseListScreen(),
    );
  }
}



class Expense {
  final String title;
  final double amount;
  final String date;

  const Expense({
    required this.title,
    required this.amount,
    required this.date,
  });
}



class ExpenseItem extends StatelessWidget {
  final Expense expense;

  const ExpenseItem({super.key, required this.expense});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: ListTile(
        title: Text(expense.title),
        subtitle: Text(expense.date),
        trailing: Text(
          '₱${expense.amount.toStringAsFixed(2)}',
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
      ),
    );
  }
}



class ExpenseListScreen extends StatefulWidget {
  const ExpenseListScreen({super.key});

  @override
  State<ExpenseListScreen> createState() => _ExpenseListScreenState();
}

class _ExpenseListScreenState extends State<ExpenseListScreen> {


  final List<Expense> _allExpenses = const [
    Expense(title: 'Monthly Motor Expenses',   amount: 3800.30,  date: 'Mar 1'),
    Expense(title: 'Gas Expenses',     amount: 60.99,  date: 'Mar 3'),
    Expense(title: 'Savings',        amount: 12000.50,  date: 'Mar 5'),
    Expense(title: 'Other Expenses',      amount: 100.75,   date: 'Mar 7'),
    Expense(title: 'Allowance',         amount: 50.00,  date: 'Mar 10'),
    Expense(title: 'Foods', amount: 100.20,  date: 'Mar 12'),
  ];

  bool _showEmpty = false;

  List<Expense> get _expenses => _showEmpty ? [] : _allExpenses;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Expenses'),
        actions: [
        
          IconButton(
            tooltip: _showEmpty ? 'Show list' : 'Show empty state',
            icon: Icon(_showEmpty ? Icons.list : Icons.inbox_outlined),
            onPressed: () => setState(() => _showEmpty = !_showEmpty),
          ),
        ],
      ),

   
      body: _expenses.isEmpty
          ? _buildEmptyState()
          : _buildList(),
    );
  }

 
  Widget _buildList() {
    return ListView.separated(
      padding: const EdgeInsets.symmetric(vertical: 12),
      itemCount: _expenses.length,
      separatorBuilder: (_, __) => const SizedBox(height: 0),
      itemBuilder: (context, index) => ExpenseItem(expense: _expenses[index]),
    );
  }

 
  Widget _buildEmptyState() {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.receipt_long_outlined,
            size: 72,
            color: Colors.grey,
          ),
          SizedBox(height: 16),
          Text(
            'No expenses yet',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Tap + to add one',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}