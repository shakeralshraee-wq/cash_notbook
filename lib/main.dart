import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'pages/home_page.dart';
import 'controllers/settings_controller.dart';
import 'controllers/theme_controller.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();
  await Hive.openBox('transactionsBox');

  Get.put(SettingsController());
  Get.put(ThemeController());

  runApp(const CashNotebookApp());
}

class CashNotebookApp extends StatelessWidget {
  const CashNotebookApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeController = Get.find<ThemeController>();
    final settingsController = Get.find<SettingsController>();

    return Obx(() => GetMaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Cash Notebook',
          theme: ThemeData.light(),
          darkTheme: ThemeData.dark(),
          themeMode: themeController.themeMode.value,
          locale: settingsController.locale.value,
          supportedLocales: const [
            Locale('en'),
            Locale('ar'),
          ],
          home: const HomePage(),
        ));
  }
}
