import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Supported app languages matching launch requirements (English & French).
enum AppLanguage {
  english(
    locale: Locale('en', 'US'),
    translationKey: 'lang_english',
    shortCode: 'EN',
  ),
  french(
    locale: Locale('fr', 'CM'),
    translationKey: 'lang_french',
    shortCode: 'FR',
  );

  const AppLanguage({
    required this.locale,
    required this.translationKey,
    required this.shortCode,
  });

  final Locale locale;
  final String translationKey;
  final String shortCode;
}

/// Global GetX controller responsible for app language state.
class LanguageController extends GetxController {
  final Rx<AppLanguage> currentLanguage = AppLanguage.english.obs;

  String get currentLabel => currentLanguage.value.translationKey.tr;

  void setLanguage(AppLanguage language) {
    if (currentLanguage.value == language) return;
    currentLanguage.value = language;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Get.updateLocale(language.locale);
    });
  }
}
