import 'package:get/get.dart';
import '../../../app/routes/app_routes.dart';
import '../../auth/controllers/auth_step_controller.dart';
import '../models/policy_document_model.dart';

class TermsPrivacyController extends GetxController {
  final AuthStepController stepController = Get.find<AuthStepController>();

  final RxBool isAgreed = false.obs;

  @override
  void onInit() {
    super.onInit();
    stepController.setStep(2);
  }

  void goBack() {
    Get.back();
  }

  void toggleAgreed() {
    isAgreed.toggle();
  }

  void openPolicyDocument(PolicyDocumentType type) {
    Get.toNamed(
      AppRoutes.policyDetail,
      arguments: type,
    );
  }

  void submitTerms() {
    if (!isAgreed.value) return;
    stepController.setStep(3);
    Get.toNamed(AppRoutes.chooseInterests);
  }
}
