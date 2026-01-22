import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../drawer_widget.dart';
import '../controllers/transactions_controller.dart';
import 'package:fl_chart/fl_chart.dart';

class AnalyticsPage extends StatelessWidget {
  const AnalyticsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<TransactionsController>();

    double totalIncome() => controller.transactions
        .where((tx) => tx.type == 'Income')
        .fold(0.0, (sum, tx) => sum + tx.amount);

    double totalExpense() => controller.transactions
        .where((tx) => tx.type == 'Expense')
        .fold(0.0, (sum, tx) => sum + tx.amount);

    return Scaffold(
      appBar: AppBar(title: const Text('Reports')),
      drawer: const AppDrawer(),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text('Total Income: \$${totalIncome()}'),
            Text('Total Expense: \$${totalExpense()}'),
            const SizedBox(height: 20),
            Expanded(
              child: PieChart(
                PieChartData(sections: [
                  PieChartSectionData(
                      value: totalIncome(),
                      color: Colors.green,
                      title: 'Income'),
                  PieChartSectionData(
                      value: totalExpense(),
                      color: Colors.red,
                      title: 'Expense'),
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
