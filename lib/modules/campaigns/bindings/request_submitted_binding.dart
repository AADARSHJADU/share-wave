import 'package:get/get.dart';
import '../controllers/request_submitted_controller.dart';

class RequestSubmittedBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<RequestSubmittedController>(() => RequestSubmittedController());
  }
}
