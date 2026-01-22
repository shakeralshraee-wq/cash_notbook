import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/settings_controller.dart';
import '../controllers/theme_controller.dart';
import '../drawer_widget.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final settingsController = Get.find<SettingsController>();
    final themeController = Get.find<ThemeController>();

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      drawer: const AppDrawer(),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Obx(() => SwitchListTile(
                  title: const Text('Dark Mode'),
                  value: themeController.themeMode.value == ThemeMode.dark,
                  onChanged: (_) => themeController.toggleTheme(),
                )),
            ListTile(
              title: const Text('Language'),
              subtitle: Obx(() => Text(
                  settingsController.locale.value.languageCode == 'en'
                      ? 'English'
                      : 'Arabic')),
              trailing: const Icon(Icons.language),
              onTap: () => settingsController.toggleLanguage(),
            ),
          ],
        ),
      ),
    );
  }
}
