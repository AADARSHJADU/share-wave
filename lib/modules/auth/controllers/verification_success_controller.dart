import 'package:get/get.dart';
import '../../../app/routes/app_routes.dart';
import '../models/otp_arguments.dart';
import 'auth_step_controller.dart';

class VerificationSuccessController extends GetxController {
  final AuthStepController stepController = Get.find<AuthStepController>();
  late final bool isRegisterFlow;

  @override
  void onInit() {
    super.onInit();
    final rawArgs = Get.arguments;
    isRegisterFlow =
        rawArgs is OtpRouteArguments && rawArgs.mode == OtpFlowMode.register;
    if (isRegisterFlow) {
      stepController.setStep(2);
    }
  }

  void goBack() {
    if (isRegisterFlow) {
      stepController.setStep(1);
    }
    Get.back();
  }

  void onContinue() {
    if (isRegisterFlow) {
      stepController.setStep(2);
      Get.toNamed(AppRoutes.completeProfile);
      return;
    }
    stepController.reset();
    Get.offAllNamed(AppRoutes.home);
  }
}
