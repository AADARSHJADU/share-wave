import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app/core/constants/app_colors.dart';
import '../../../app/core/theme/app_text_styles.dart';
import '../../../app/routes/app_routes.dart';
import '../../auth/controllers/auth_step_controller.dart';

class CompleteProfileController extends GetxController {
  final AuthStepController stepController = Get.find<AuthStepController>();

  final TextEditingController fullNameController = TextEditingController();
  final FocusNode fullNameFocusNode = FocusNode();

  final RxnString selectedCity = RxnString();
  final RxString fullName = ''.obs;
  final RxnString validationError = RxnString();

  static const List<String> cameroonCities = [
    'Douala',
    'Yaoundé',
    'Bamenda',
    'Bafoussam',
    'Garoua',
    'Maroua',
    'Ngaoundéré',
    'Limbe',
    'Buea',
    'Kribi',
  ];

  bool get canSubmit =>
      fullName.value.trim().isNotEmpty && selectedCity.value != null;

  @override
  void onInit() {
    super.onInit();
    stepController.setStep(2);
  }

  void onNameChanged(String value) {
    fullName.value = value;
    if (validationError.value != null) {
      validationError.value = null;
    }
  }

  void goBack() {
    Get.back();
  }

  void openCityPicker(BuildContext context) {
    FocusScope.of(context).unfocus();
    Get.bottomSheet(
      Container(
        decoration: const BoxDecoration(
          color: AppColors.surfaceWhite,
          borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
        ),
        padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),
        child: SafeArea(
          top: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppColors.progressTrack,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'select_your_city'.tr,
                style: AppTextStyles.displayTitle(fontSize: 18),
              ),
              const SizedBox(height: 12),
              Flexible(
                child: ListView.separated(
                  shrinkWrap: true,
                  itemCount: cameroonCities.length,
                  separatorBuilder: (_, _) =>
                      const Divider(height: 1, color: AppColors.inputBorder),
                  itemBuilder: (_, index) {
                    final city = cameroonCities[index];
                    final isSelected = selectedCity.value == city;
                    return ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(
                        Icons.location_on_outlined,
                        color: AppColors.tealDark,
                      ),
                      title: Text(city, style: AppTextStyles.inputText()),
                      trailing: isSelected
                          ? const Icon(
                              Icons.check_circle_rounded,
                              size: 18,
                              color: AppColors.tealAccent,
                            )
                          : null,
                      onTap: () {
                        selectedCity.value = city;
                        validationError.value = null;
                        Get.back();
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void submitProfile() {
    if (!canSubmit) {
      validationError.value = 'profile_validation_error'.tr;
      return;
    }
    validationError.value = null;
    Get.toNamed(AppRoutes.confirmAge);
  }

  @override
  void onClose() {
    fullNameController.dispose();
    fullNameFocusNode.dispose();
    super.onClose();
  }
}
