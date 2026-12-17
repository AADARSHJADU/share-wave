import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app/routes/app_routes.dart';
import '../../auth/controllers/auth_step_controller.dart';

class ConfirmAgeController extends GetxController {
  final AuthStepController stepController = Get.find<AuthStepController>();

  final TextEditingController ageController = TextEditingController();
  final FocusNode ageFocusNode = FocusNode();

  final RxString rawAge = ''.obs;

  int? get parsedAge => int.tryParse(rawAge.value.trim());

  bool get isUnderAgeError {
    final val = parsedAge;
    if (rawAge.value.trim().isEmpty) return false;
    return val == null || val < 18 || val > 120;
  }

  bool get isAgeValid {
    final val = parsedAge;
    return val != null && val >= 18 && val <= 120;
  }

  @override
  void onInit() {
    super.onInit();
    stepController.setStep(2);
  }

  void onAgeChanged(String value) {
    rawAge.value = value;
  }

  void goBack() {
    Get.back();
  }

  void submitAge() {
    if (!isAgeValid) return;
    Get.toNamed(AppRoutes.termsPrivacy);
  }

  @override
  void onClose() {
    ageController.dispose();
    ageFocusNode.dispose();
    super.onClose();
  }
}
