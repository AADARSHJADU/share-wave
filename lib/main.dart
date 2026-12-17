import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'app/bindings/initial_binding.dart';
import 'app/core/localization/app_translations.dart';
import 'app/core/localization/language_controller.dart';
import 'app/core/theme/app_theme.dart';
import 'app/routes/app_pages.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      statusBarBrightness: Brightness.light,
    ),
  );
  runApp(const ShareWaveApp());
}

class ShareWaveApp extends StatelessWidget {
  const ShareWaveApp({super.key});

  @override
  Widget build(BuildContext context) {
    final languageController = Get.put<LanguageController>(
      LanguageController(),
      permanent: true,
    );

    return Obx(
      () => GetMaterialApp(
        title: 'ShareWave',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        translations: AppTranslations(),
        locale: languageController.currentLanguage.value.locale,
        fallbackLocale: AppLanguage.english.locale,
        initialBinding: InitialBinding(),
        initialRoute: AppPages.initial,
        getPages: AppPages.pages,
      ),
    );
  }
}
