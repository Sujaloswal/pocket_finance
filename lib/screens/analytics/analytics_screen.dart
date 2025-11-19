import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../providers/transaction_provider.dart';
import '../../core/constants/app_constants.dart';

class AnalyticsScreen extends ConsumerWidget {
  const AnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final transactionsAsync = ref.watch(transactionNotifierProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Analytics')),
      body: transactionsAsync.when(
        data: (transactions) {
          if (transactions.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.analytics_outlined, size: 80, 
                    color: Colors.grey.shade400),
                  const SizedBox(height: 16),
                  const Text('No data to analyze yet'),
                ],
              ),
            );
          }

          final expenses = transactions.where((t) => t.type == AppConstants.expense).toList();
          final categoryTotals = <String, double>{};
          
          for (var transaction in expenses) {
            categoryTotals[transaction.category] = 
              (categoryTotals[transaction.category] ?? 0) + transaction.amount;
          }

          final sortedCategories = categoryTotals.entries.toList()
            ..sort((a, b) => b.value.compareTo(a.value));

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Expense by Category', 
                  style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 24),
                if (sortedCategories.isNotEmpty)
                  SizedBox(
                    height: 250,
                    child: PieChart(
                      PieChartData(
                        sections: sortedCategories.take(5).map((entry) {
                          final index = sortedCategories.indexOf(entry);
                          return PieChartSectionData(
                            value: entry.value,
                            title: '\$${entry.value.toStringAsFixed(0)}',
                            color: _getColor(index),
                            radius: 100,
                            titleStyle: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          );
                        }).toList(),
                        sectionsSpace: 2,
                        centerSpaceRadius: 40,
                      ),
                    ),
                  ),
                const SizedBox(height: 24),
                ...sortedCategories.map((entry) {
                  final index = sortedCategories.indexOf(entry);
                  final total = sortedCategories.fold(0.0, (sum, e) => sum + e.value);
                  final percentage = (entry.value / total * 100).toStringAsFixed(1);
                  
                  return Card(
                    margin: const EdgeInsets.only(bottom: 8),
                    child: ListTile(
                      leading: Container(
                        width: 12,
                        height: 12,
                        decoration: BoxDecoration(
                          color: _getColor(index),
                          shape: BoxShape.circle,
                        ),
                      ),
                      title: Text(entry.key),
                      trailing: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text('\$${entry.value.toStringAsFixed(2)}',
                            style: const TextStyle(fontWeight: FontWeight.bold)),
                          Text('$percentage%', 
                            style: Theme.of(context).textTheme.bodySmall),
                        ],
                      ),
                    ),
                  );
                }),
              ],
            ),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(child: Text('Error: $error')),
      ),
    );
  }

  Color _getColor(int index) {
    final colors = [
      Colors.blue,
      Colors.red,
      Colors.green,
      Colors.orange,
      Colors.purple,
      Colors.teal,
      Colors.pink,
      Colors.amber,
    ];
    return colors[index % colors.length];
  }
}
