import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app/core/constants/app_colors.dart';
import '../../../app/core/constants/app_spacing.dart';
import '../../../app/core/theme/app_text_styles.dart';
import '../../../app/custom_widgets/custom_widgets.dart';
import '../controllers/complete_profile_controller.dart';

class CompleteProfileView extends GetView<CompleteProfileController> {
  const CompleteProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      resizeToAvoidBottomInset: true,
      body: CustomScreenBackground(
        effect: AppBackgroundEffect.bottomWaves,
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.horizontalPage,
              ),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: IntrinsicHeight(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          CustomBackButton(onPressed: controller.goBack),
                          Obx(
                            () => CustomStepBar(
                              totalSteps: 4,
                              currentStep:
                                  controller.stepController.currentStep.value,
                            ),
                          ),
                          const SizedBox(width: 40),
                        ],
                      ),
                      const SizedBox(height: 36),
                      IntrinsicWidth(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Align(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                'complete_profile_title'.tr,
                                style: AppTextStyles.loginTitle(),
                              ),
                            ),
                            const CustomGoldSwoosh(width: 132, height: 11),
                          ],
                        ),
                      ),
                      const SizedBox(height: 14),
                      Text(
                        'complete_profile_subtitle'.tr,
                        style: AppTextStyles.bodySubtitle(fontSize: 14.5),
                      ),
                      const SizedBox(height: 28),
                      Row(
                        children: [
                          const Icon(
                            Icons.person_outline_rounded,
                            size: 18,
                            color: AppColors.textPrimary,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'full_name'.tr,
                            style: AppTextStyles.fieldLabel(),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      _NameTextField(
                        controller: controller.fullNameController,
                        focusNode: controller.fullNameFocusNode,
                        hintText: 'full_name_hint'.tr,
                        onChanged: controller.onNameChanged,
                      ),
                      const SizedBox(height: 20),
                      Text(
                        'city'.tr,
                        style: AppTextStyles.fieldLabel(),
                      ),
                      const SizedBox(height: 10),
                      Obx(
                        () => _CitySelectorField(
                          selectedCity: controller.selectedCity.value,
                          placeholder: 'select_your_city'.tr,
                          onTap: () => controller.openCityPicker(context),
                        ),
                      ),
                      Obx(() {
                        final error = controller.validationError.value;
                        if (error == null) return const SizedBox.shrink();
                        return Padding(
                          padding: const EdgeInsets.only(top: 8, left: 4),
                          child: Text(
                            error,
                            style: AppTextStyles.caption(
                              color: AppColors.errorRed,
                              fontSize: 12.5,
                            ),
                          ),
                        );
                      }),
                      const SizedBox(height: 20),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 16,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.infoBannerSurface,
                          borderRadius: BorderRadius.circular(
                            AppSpacing.cardRadius,
                          ),
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.info_outline_rounded,
                              size: 20,
                              color: AppColors.tealAccent,
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                'profile_settings_hint'.tr,
                                style: AppTextStyles.infoBanner(),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Spacer(),
                      const SizedBox(height: 28),
                      CustomButton.primary(
                        label: 'continue_btn'.tr,
                        onPressed: controller.submitProfile,
                      ),
                      const SizedBox(height: 82),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _NameTextField extends StatelessWidget {
  const _NameTextField({
    required this.controller,
    required this.focusNode,
    required this.hintText,
    required this.onChanged,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final String hintText;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 54,
      decoration: BoxDecoration(
        color: AppColors.surfaceWhite,
        borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
        border: Border.all(color: AppColors.inputBorder, width: 1.1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.035),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: TextField(
        controller: controller,
        focusNode: focusNode,
        textCapitalization: TextCapitalization.words,
        textInputAction: TextInputAction.next,
        onChanged: onChanged,
        style: AppTextStyles.inputText(),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: AppTextStyles.inputHint(),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 15,
          ),
          isDense: true,
        ),
      ),
    );
  }
}

class _CitySelectorField extends StatelessWidget {
  const _CitySelectorField({
    required this.selectedCity,
    required this.placeholder,
    required this.onTap,
  });

  final String? selectedCity;
  final String placeholder;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final hasValue = selectedCity != null;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
      child: Container(
        height: 54,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        decoration: BoxDecoration(
          color: AppColors.surfaceWhite,
          borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
          border: Border.all(color: AppColors.inputBorder, width: 1.1),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.035),
              blurRadius: 10,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            const Icon(
              Icons.location_on_outlined,
              size: 20,
              color: AppColors.textPrimary,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                selectedCity ?? placeholder,
                style: hasValue
                    ? AppTextStyles.inputText()
                    : AppTextStyles.inputHint(fontSize: 14.5),
              ),
            ),
            const Icon(
              Icons.keyboard_arrow_down_rounded,
              size: 22,
              color: AppColors.textPrimary,
            ),
          ],
        ),
      ),
    );
  }
}
