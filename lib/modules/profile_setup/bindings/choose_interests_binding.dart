import 'package:get/get.dart';
import '../controllers/choose_interests_controller.dart';

class ChooseInterestsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ChooseInterestsController>(() => ChooseInterestsController());
  }
}
