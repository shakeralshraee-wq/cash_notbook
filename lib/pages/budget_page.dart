import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../drawer_widget.dart';
import '../controllers/budget_controller.dart';

class BudgetPage extends StatelessWidget {
  const BudgetPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(BudgetController());

    return Scaffold(
      appBar: AppBar(title: const Text('Budget')),
      drawer: const AppDrawer(),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: controller.budgetController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Set your monthly budget'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: controller.saveBudget,
              child: const Text('Save'),
            ),
            const SizedBox(height: 20),
            Obx(() => Text('Current Budget: \$${controller.budget.value}')),
          ],
        ),
      ),
    );
  }
}
