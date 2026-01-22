import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/transactions_controller.dart';
import '../drawer_widget.dart';
import '../models/transaction_model.dart';

class TransactionsPage extends StatelessWidget {
  const TransactionsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(TransactionsController());

    return Scaffold(
      appBar: AppBar(title: const Text('Transactions')),
      drawer: const AppDrawer(),
      body: Obx(() {
        if (controller.transactions.isEmpty) {
          return const Center(child: Text('No transactions'));
        }
        return ListView.builder(
          itemCount: controller.transactions.length,
          itemBuilder: (context, index) {
            final tx = controller.transactions[index];
            return ListTile(
              title: Text('${tx.type}: \$${tx.amount}'),
              subtitle: Text('${tx.category} - ${tx.date}'),
              leading: Icon(
                tx.type == 'Income' ? Icons.add : Icons.remove,
                color: tx.type == 'Income' ? Colors.green : Colors.red,
              ),
              trailing: IconButton(
                icon: const Icon(Icons.delete),
                onPressed: () => controller.deleteTransaction(index),
              ),
            );
          },
        );
      }),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () {
          Get.defaultDialog(
            title: 'Add Transaction',
            content: TransactionForm(controller: controller),
          );
        },
      ),
    );
  }
}

class TransactionForm extends StatelessWidget {
  final TransactionsController controller;
  TransactionForm({required this.controller, super.key});

  final typeController = 'Income'.obs;
  final categoryController = TextEditingController();
  final amountController = TextEditingController();
  final dateController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Obx(() => DropdownButton<String>(
              value: typeController.value,
              items: const [
                DropdownMenuItem(value: 'Income', child: Text('Income')),
                DropdownMenuItem(value: 'Expense', child: Text('Expense')),
              ],
              onChanged: (val) => typeController.value = val!,
            )),
        TextField(
          controller: categoryController,
          decoration: const InputDecoration(labelText: 'Category'),
        ),
        TextField(
          controller: amountController,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(labelText: 'Amount'),
        ),
        TextField(
          controller: dateController,
          decoration: const InputDecoration(labelText: 'Date'),
        ),
        ElevatedButton(
          onPressed: () {
            if (categoryController.text.isNotEmpty &&
                amountController.text.isNotEmpty &&
                dateController.text.isNotEmpty) {
              controller.addTransaction(TransactionModel(
                  type: typeController.value,
                  category: categoryController.text,
                  amount: double.tryParse(amountController.text) ?? 0,
                  date: dateController.text));
              Get.back();
            }
          },
          child: const Text('Add'),
        )
      ],
    );
  }
}
