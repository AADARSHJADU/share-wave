import 'package:get/get.dart';
import '../controllers/approved_to_post_controller.dart';

class ApprovedToPostBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ApprovedToPostController>(() => ApprovedToPostController());
  }
}
