import 'package:get/get.dart';
import '../controllers/confirm_age_controller.dart';

class ConfirmAgeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ConfirmAgeController>(() => ConfirmAgeController());
  }
}
