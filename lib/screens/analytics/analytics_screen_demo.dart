import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class AnalyticsScreenDemo extends StatelessWidget {
  const AnalyticsScreenDemo({super.key});

  @override
  Widget build(BuildContext context) {
    final categoryData = {
      'Food & Dining': 195.0,
      'Transportation': 80.0,
      'Bills & Utilities': 120.0,
      'Entertainment': 60.0,
      'Shopping': 200.0,
    };

    final sortedCategories = categoryData.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Analytics'),
        actions: [
          Chip(
            label: const Text('DEMO MODE', style: TextStyle(fontSize: 12)),
            backgroundColor: Colors.orange.shade100,
          ),
          const SizedBox(width: 16),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Expense by Category',
                style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 24),
            SizedBox(
              height: 250,
              child: PieChart(
                PieChartData(
                  sections: sortedCategories.map((entry) {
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
