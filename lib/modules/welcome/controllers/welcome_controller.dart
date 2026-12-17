import 'package:get/get.dart';
import '../../../app/core/localization/language_controller.dart';
import '../../../app/routes/app_routes.dart';

class WelcomeController extends GetxController {
  final LanguageController languageController = Get.find<LanguageController>();

  void goToOnboarding() {
    Get.toNamed(AppRoutes.onboarding);
  }

  void goToLogin() {
    Get.toNamed(AppRoutes.login);
  }

  void selectLanguage(AppLanguage language) {
    languageController.setLanguage(language);
  }
}
