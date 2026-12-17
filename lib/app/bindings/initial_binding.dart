import 'package:get/get.dart';
import '../../modules/auth/controllers/auth_step_controller.dart';
import '../core/localization/language_controller.dart';

/// Registers app-wide permanent controllers at startup.
class InitialBinding extends Bindings {
  @override
  void dependencies() {
    if (!Get.isRegistered<LanguageController>()) {
      Get.put<LanguageController>(LanguageController(), permanent: true);
    }
    if (!Get.isRegistered<AuthStepController>()) {
      Get.put<AuthStepController>(AuthStepController(), permanent: true);
    }
  }
}
