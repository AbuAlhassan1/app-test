import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocaleProvider extends GetxController {
  final Rx<Locale> _locale = const Locale('ar').obs;

  Locale get locale => _locale.value;
  bool get isArabic => _locale.value.languageCode == 'ar';

  @override
  void onInit() {
    super.onInit();
    _loadLocale();
  }

  Future<void> _loadLocale() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final languageCode = prefs.getString('language_code') ?? 'ar';
      _locale.value = Locale(languageCode);
    } catch (e) {
      print('Error loading locale: $e');
    }
  }

  Future<void> setLocale(Locale locale) async {
    _locale.value = locale;
    Get.updateLocale(locale);
    
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('language_code', locale.languageCode);
    } catch (e) {
      print('Error saving locale: $e');
    }
  }

  void toggleLocale() {
    final newLocale = _locale.value.languageCode == 'ar'
        ? const Locale('en')
        : const Locale('ar');
    setLocale(newLocale);
  }
}
