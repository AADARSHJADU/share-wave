import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../../app/core/constants/app_colors.dart';
import '../../../app/core/constants/app_spacing.dart';
import '../../../app/core/theme/app_text_styles.dart';
import '../../../app/custom_widgets/custom_widgets.dart';
import '../controllers/confirm_age_controller.dart';

class ConfirmAgeView extends GetView<ConfirmAgeController> {
  const ConfirmAgeView({super.key});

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
                      const SizedBox(height: 28),
                      const Center(
                        child: CustomAgeShieldBadge(size: 132),
                      ),
                      const SizedBox(height: 36),
                      Center(
                        child: IntrinsicWidth(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'confirm_age_title'.tr,
                                textAlign: TextAlign.center,
                                style: AppTextStyles.displayTitle(
                                  color: AppColors.textPrimary,
                                  fontSize: 29,
                                ),
                              ),
                              const CustomGoldSwoosh(width: 130, height: 11),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Center(
                        child: Text(
                          'confirm_age_subtitle'.tr,
                          textAlign: TextAlign.center,
                          style: AppTextStyles.bodySubtitle(fontSize: 14.5),
                        ),
                      ),
                      const Spacer(),
                      const SizedBox(height: 24),
                      Text(
                        'enter_your_age'.tr,
                        style: AppTextStyles.fieldLabel(),
                      ),
                      const SizedBox(height: 10),
                      Container(
                        height: 54,
                        decoration: BoxDecoration(
                          color: AppColors.surfaceWhite,
                          borderRadius: BorderRadius.circular(
                            AppSpacing.cardRadius,
                          ),
                          border: Border.all(
                            color: AppColors.inputBorder,
                            width: 1.1,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.035),
                              blurRadius: 10,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: TextField(
                          controller: controller.ageController,
                          focusNode: controller.ageFocusNode,
                          keyboardType: TextInputType.number,
                          textInputAction: TextInputAction.done,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                            LengthLimitingTextInputFormatter(3),
                          ],
                          onChanged: controller.onAgeChanged,
                          style: AppTextStyles.inputText(),
                          decoration: InputDecoration(
                            hintText: 'age_hint'.tr,
                            hintStyle: AppTextStyles.inputHint(),
                            border: InputBorder.none,
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 15,
                            ),
                            isDense: true,
                          ),
                        ),
                      ),
                      Obx(() {
                        if (!controller.isUnderAgeError) {
                          return const SizedBox.shrink();
                        }
                        return Padding(
                          padding: const EdgeInsets.only(top: 12),
                          child: Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 14,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFDE4DC),
                              borderRadius: BorderRadius.circular(
                                AppSpacing.cardRadius,
                              ),
                            ),
                            child: Text(
                              'age_validation_error'.tr,
                              style: AppTextStyles.caption(
                                color: const Color(0xFFE02B1D),
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        );
                      }),
                      const SizedBox(height: 18),
                      Obx(
                        () => CustomButton.primary(
                          label: 'continue_btn'.tr,
                          onPressed: controller.isAgeValid
                              ? controller.submitAge
                              : null,
                        ),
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
