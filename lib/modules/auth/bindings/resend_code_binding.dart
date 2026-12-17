import 'package:get/get.dart';
import '../controllers/resend_code_controller.dart';

class ResendCodeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ResendCodeController>(() => ResendCodeController());
  }
}
