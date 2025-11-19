import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../models/transaction_model.dart';
import 'add_transaction_screen_demo.dart';

class TransactionsScreenDemo extends StatefulWidget {
  const TransactionsScreenDemo({super.key});

  @override
  State<TransactionsScreenDemo> createState() => _TransactionsScreenDemoState();
}

class _TransactionsScreenDemoState extends State<TransactionsScreenDemo> {
  List<TransactionModel> transactions = [
    TransactionModel(
      id: '1',
      userId: 'demo',
      type: 'income',
      amount: 3000,
      category: 'Salary',
      description: 'Monthly salary',
      date: DateTime.now().subtract(const Duration(days: 1)),
    ),
    TransactionModel(
      id: '2',
      userId: 'demo',
      type: 'expense',
      amount: 150,
      category: 'Food & Dining',
      description: 'Groceries',
      date: DateTime.now().subtract(const Duration(days: 2)),
    ),
    TransactionModel(
      id: '3',
      userId: 'demo',
      type: 'expense',
      amount: 45,
      category: 'Food & Dining',
      description: 'Restaurant',
      date: DateTime.now().subtract(const Duration(days: 3)),
    ),
    TransactionModel(
      id: '4',
      userId: 'demo',
      type: 'expense',
      amount: 80,
      category: 'Transportation',
      description: 'Gas',
      date: DateTime.now().subtract(const Duration(days: 4)),
    ),
    TransactionModel(
      id: '5',
      userId: 'demo',
      type: 'income',
      amount: 500,
      category: 'Freelance',
      description: 'Project payment',
      date: DateTime.now().subtract(const Duration(days: 5)),
    ),
    TransactionModel(
      id: '6',
      userId: 'demo',
      type: 'expense',
      amount: 120,
      category: 'Bills & Utilities',
      description: 'Electricity bill',
      date: DateTime.now().subtract(const Duration(days: 6)),
    ),
    TransactionModel(
      id: '7',
      userId: 'demo',
      type: 'expense',
      amount: 60,
      category: 'Entertainment',
      description: 'Movie tickets',
      date: DateTime.now().subtract(const Duration(days: 7)),
    ),
    TransactionModel(
      id: '8',
      userId: 'demo',
      type: 'expense',
      amount: 200,
      category: 'Shopping',
      description: 'Clothes',
      date: DateTime.now().subtract(const Duration(days: 8)),
    ),
  ];

  void _addTransaction(TransactionModel transaction) {
    setState(() {
      transactions.insert(0, transaction);
    });
  }

  @override
  Widget build(BuildContext context) {
    final income = transactions
        .where((t) => t.type == 'income')
        .fold(0.0, (sum, t) => sum + t.amount);
    final expense = transactions
        .where((t) => t.type == 'expense')
        .fold(0.0, (sum, t) => sum + t.amount);
    final balance = income - expense;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Transactions'),
        actions: [
          Chip(
            label: const Text('DEMO MODE', style: TextStyle(fontSize: 12)),
            backgroundColor: Colors.orange.shade100,
          ),
          const SizedBox(width: 16),
        ],
      ),
      body: Column(
        children: [
          Card(
            margin: const EdgeInsets.all(16),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Text('Total Balance',
                      style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 8),
                  Text(
                    '\$${balance.toStringAsFixed(2)}',
                    style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: balance >= 0 ? Colors.green : Colors.red,
                        ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildSummaryItem(context, 'Income', income, Colors.green),
                      _buildSummaryItem(context, 'Expense', expense, Colors.red),
                    ],
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: transactions.length,
              itemBuilder: (context, index) {
                final transaction = transactions[index];
                final isIncome = transaction.type == 'income';

                return Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor:
                          isIncome ? Colors.green.shade100 : Colors.red.shade100,
                      child: Icon(
                        isIncome ? Icons.arrow_downward : Icons.arrow_upward,
                        color: isIncome ? Colors.green : Colors.red,
                      ),
                    ),
                    title: Text(transaction.category),
                    subtitle: Text(
                      '${DateFormat.yMMMd().format(transaction.date)}'
                      '${transaction.description != null ? ' • ${transaction.description}' : ''}',
                    ),
                    trailing: Text(
                      '${isIncome ? '+' : '-'}\$${transaction.amount.toStringAsFixed(2)}',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: isIncome ? Colors.green : Colors.red,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const AddTransactionScreenDemo(),
            ),
          );
          if (result != null && result is TransactionModel) {
            _addTransaction(result);
            if (mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Transaction added!')),
              );
            }
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildSummaryItem(
      BuildContext context, String label, double amount, Color color) {
    return Column(
      children: [
        Text(label, style: Theme.of(context).textTheme.bodyMedium),
        const SizedBox(height: 4),
        Text(
          '\$${amount.toStringAsFixed(2)}',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
      ],
    );
  }
}
