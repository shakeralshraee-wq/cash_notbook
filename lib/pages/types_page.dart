import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../drawer_widget.dart';
import '../controllers/categories_controller.dart';

class TypesPage extends StatelessWidget {
  const TypesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(CategoriesController());

    return Scaffold(
      appBar: AppBar(title: const Text('Categories')),
      drawer: const AppDrawer(),
      body: Obx(() {
        if (controller.categories.isEmpty) return const Center(child: Text('No categories'));
        return ListView.builder(
          itemCount: controller.categories.length,
          itemBuilder: (context, index) {
            final cat = controller.categories[index];
            return ListTile(
              title: Text(cat),
              trailing: IconButton(
                icon: const Icon(Icons.delete),
                onPressed: () => controller.deleteCategory(index),
              ),
            );
          },
        );
      }),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Get.defaultDialog(
            title: 'Add Category',
            content: TextField(
              onSubmitted: (val) {
                controller.addCategory(val);
                Get.back();
              },
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
