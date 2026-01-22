import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/transactions_controller.dart';
import '../drawer_widget.dart';

class ExpensePage extends StatelessWidget {
  const ExpensePage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<TransactionsController>();
    final expenses = controller.transactions.where((tx) => tx.type == 'Expense').toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Expense')),
      drawer: const AppDrawer(),
      body: ListView.builder(
        itemCount: expenses.length,
        itemBuilder: (context, index) {
          final tx = expenses[index];
          return ListTile(
            title: Text('${tx.category}: \$${tx.amount}'),
            subtitle: Text(tx.date),
          );
        },
      ),
    );
  }
}
