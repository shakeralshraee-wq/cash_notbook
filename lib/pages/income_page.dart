import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/transactions_controller.dart';
import '../drawer_widget.dart';
import '../models/transaction_model.dart';

class IncomePage extends StatelessWidget {
  const IncomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<TransactionsController>();
    final incomes = controller.transactions.where((tx) => tx.type == 'Income').toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Income')),
      drawer: const AppDrawer(),
      body: ListView.builder(
        itemCount: incomes.length,
        itemBuilder: (context, index) {
          final tx = incomes[index];
          return ListTile(
            title: Text('${tx.category}: \$${tx.amount}'),
            subtitle: Text(tx.date),
          );
        },
      ),
    );
  }
}
