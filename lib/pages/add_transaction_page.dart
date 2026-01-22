import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/transactions_controller.dart';
import '../models/transaction_model.dart';

class AddTransactionPage extends StatelessWidget {
  const AddTransactionPage({super.key});

  @override
  Widget build(BuildContext context) {
    final typeController = TextEditingController();
    final amountController = TextEditingController();
    final categoryController = TextEditingController();
    final controller = Get.find<TransactionsController>();

    return Scaffold(
      appBar: AppBar(title: const Text('Add Transaction')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            DropdownButtonFormField<String>(
              value: 'Income',
              items: const [
                DropdownMenuItem(value: 'Income', child: Text('Income')),
                DropdownMenuItem(value: 'Expense', child: Text('Expense')),
              ],
              onChanged: (val) => typeController.text = val!,
              decoration: const InputDecoration(labelText: 'Type'),
            ),
            TextField(controller: amountController, decoration: const InputDecoration(labelText: 'Amount'), keyboardType: TextInputType.number),
            TextField(controller: categoryController, decoration: const InputDecoration(labelText: 'Category')),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                final tx = TransactionModel(
                  type: typeController.text.isEmpty ? 'Income' : typeController.text,
                  amount: double.parse(amountController.text),
                  category: categoryController.text,
                  date: DateTime.now().toString(),
                );
                controller.addTransaction(tx);
                Get.back();
              },
              child: const Text('Add'),
            ),
          ],
        ),
      ),
    );
  }
}
