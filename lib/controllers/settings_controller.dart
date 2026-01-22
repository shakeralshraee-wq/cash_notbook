import 'package:get/get.dart';
import 'package:flutter/material.dart';

class SettingsController extends GetxController {
  Rx<Locale> locale = const Locale('en').obs;

  void toggleLanguage() {
    locale.value = locale.value.languageCode == 'en'
        ? const Locale('ar')
        : const Locale('en');
    Get.updateLocale(locale.value);
  }
}
