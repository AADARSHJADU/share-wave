import 'package:get/get.dart';
import '../controllers/policy_detail_controller.dart';

class PolicyDetailBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PolicyDetailController>(() => PolicyDetailController());
  }
}
