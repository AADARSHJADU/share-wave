import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app/core/constants/app_colors.dart';
import '../../../app/routes/app_routes.dart';
import '../../auth/controllers/auth_step_controller.dart';
import '../models/interest_category_model.dart';

class ChooseInterestsController extends GetxController {
  final AuthStepController stepController = Get.find<AuthStepController>();

  static const int maxSelections = 5;

  final List<InterestCategoryModel> categories =
      InterestCategoryModel.defaultCategories;

  final RxSet<String> selectedIds = <String>{}.obs;

  int get selectedCount => selectedIds.length;
  bool get canSubmit => selectedIds.isNotEmpty;

  @override
  void onInit() {
    super.onInit();
    stepController.setStep(3);
  }

  void goBack() {
    stepController.setStep(2);
    Get.back();
  }

  bool isSelected(String id) => selectedIds.contains(id);

  void toggleCategory(String id) {
    if (selectedIds.contains(id)) {
      selectedIds.remove(id);
      return;
    }

    if (selectedIds.length >= maxSelections) {
      Get.snackbar(
        'max_interests_title'.tr,
        'max_interests_message'.tr,
        snackPosition: SnackPosition.TOP,
        backgroundColor: AppColors.textPrimary,
        colorText: Colors.white,
        margin: const EdgeInsets.all(16),
        borderRadius: 12,
      );
      return;
    }
    selectedIds.add(id);
  }

  void submitInterests() {
    if (!canSubmit) return;
    stepController.setStep(AuthStepController.totalRegistrationSteps);
    Get.offAllNamed(AppRoutes.home);
  }
}
