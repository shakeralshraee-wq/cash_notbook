import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'pages/home_page.dart';
import 'pages/income_page.dart';
import 'pages/expense_page.dart';
import 'pages/transactions_page.dart';
import 'pages/types_page.dart';
import 'pages/analytics_page.dart';
import 'pages/settings_page.dart';
import 'pages/profile_page.dart';
import 'pages/budget_page.dart';
import 'pages/info_page.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          const DrawerHeader(child: Text('Cash Notebook', style: TextStyle(fontSize: 24))),
          ListTile(title: const Text('Home'), onTap: () => Get.offAll(() => const HomePage())),
          ListTile(title: const Text('Income'), onTap: () => Get.to(() => const IncomePage())),
          ListTile(title: const Text('Expense'), onTap: () => Get.to(() => const ExpensePage())),
          ListTile(title: const Text('Transactions'), onTap: () => Get.to(() => const TransactionsPage())),
          ListTile(title: const Text('Categories'), onTap: () => Get.to(() => const TypesPage())),
          ListTile(title: const Text('Reports'), onTap: () => Get.to(() => const AnalyticsPage())),
          ListTile(title: const Text('Settings'), onTap: () => Get.to(() => const SettingsPage())),
          ListTile(title: const Text('Profile'), onTap: () => Get.to(() => const ProfilePage())),
          ListTile(title: const Text('Budget'), onTap: () => Get.to(() => const BudgetPage())),
          ListTile(title: const Text('About'), onTap: () => Get.to(() => const InfoPage())),
        ],
      ),
    );
  }
}
