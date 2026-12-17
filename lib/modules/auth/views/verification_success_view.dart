import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app/core/constants/app_colors.dart';
import '../../../app/core/constants/app_spacing.dart';
import '../../../app/core/theme/app_text_styles.dart';
import '../../../app/custom_widgets/custom_widgets.dart';
import '../controllers/verification_success_controller.dart';

class VerificationSuccessView extends GetView<VerificationSuccessController> {
  const VerificationSuccessView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScreenBackground(
        effect: AppBackgroundEffect.bottomWaves,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.horizontalPage,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 12),
              if (controller.isRegisterFlow)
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
                )
              else
                CustomBackButton(onPressed: controller.goBack),
              const Spacer(flex: 2),
              const Center(
                child: CustomSuccessOrb(size: 162),
              ),
              const SizedBox(height: 22),
              Center(
                child: IntrinsicWidth(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'verification_successful_title'.tr,
                        textAlign: TextAlign.center,
                        style: AppTextStyles.displayTitle(
                          color: AppColors.textPrimary,
                          fontSize: 31,
                          height: 1.15,
                        ),
                      ),
                      const CustomGoldSwoosh(width: 132, height: 11),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Center(
                child: Text(
                  'verification_successful_subtitle'.tr,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.bodySubtitle(fontSize: 14.5),
                ),
              ),
              const Spacer(flex: 4),
              CustomButton.primary(
                label: 'continue_btn'.tr,
                onPressed: controller.onContinue,
              ),
              const SizedBox(height: 82),
            ],
          ),
        ),
      ),
    );
  }
}
