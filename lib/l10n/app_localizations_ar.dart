// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'دفتر النقدية';

  @override
  String get home => 'الرئيسية';

  @override
  String get addTransaction => 'إضافة عملية';

  @override
  String get income => 'دخل';

  @override
  String get expense => 'مصروف';

  @override
  String get balance => 'الرصيد';

  @override
  String get transactions => 'المعاملات';

  @override
  String get categories => 'الفئات';

  @override
  String get reports => 'التقارير';

  @override
  String get settings => 'الإعدادات';

  @override
  String get darkMode => 'الوضع الداكن';

  @override
  String get language => 'اللغة';

  @override
  String get profile => 'الملف الشخصي';

  @override
  String get budget => 'الميزانية';

  @override
  String get about => 'حول التطبيق';
}
