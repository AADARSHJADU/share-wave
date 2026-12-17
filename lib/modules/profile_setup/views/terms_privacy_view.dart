import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app/core/constants/app_colors.dart';
import '../../../app/core/constants/app_spacing.dart';
import '../../../app/core/theme/app_text_styles.dart';
import '../../../app/custom_widgets/custom_widgets.dart';
import '../controllers/terms_privacy_controller.dart';
import '../models/policy_document_model.dart';

class TermsPrivacyView extends GetView<TermsPrivacyController> {
  const TermsPrivacyView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScreenBackground(
        effect: AppBackgroundEffect.bottomWaves,
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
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
                      const SizedBox(height: 26),
                      IntrinsicWidth(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Align(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                'terms_privacy_title'.tr,
                                style: AppTextStyles.loginTitle(),
                              ),
                            ),
                            const CustomGoldSwoosh(width: 138, height: 11),
                          ],
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'terms_privacy_subtitle'.tr,
                        style: AppTextStyles.bodySubtitle(fontSize: 14.5),
                      ),
                      const SizedBox(height: 22),
                      _DocumentItemCard(
                        icon: Icons.description_outlined,
                        title: 'terms_service_title'.tr,
                        subtitle: 'terms_service_sub'.tr,
                        onTap: () => controller.openPolicyDocument(
                          PolicyDocumentType.terms,
                        ),
                      ),
                      const SizedBox(height: 12),
                      _DocumentItemCard(
                        icon: Icons.gpp_good_outlined,
                        title: 'privacy_policy_title'.tr,
                        subtitle: 'privacy_policy_sub'.tr,
                        onTap: () => controller.openPolicyDocument(
                          PolicyDocumentType.privacy,
                        ),
                      ),
                      const SizedBox(height: 12),
                      _DocumentItemCard(
                        icon: Icons.receipt_long_outlined,
                        title: 'reward_conditions_title'.tr,
                        subtitle: 'reward_conditions_sub'.tr,
                        onTap: () => controller.openPolicyDocument(
                          PolicyDocumentType.rewardConditions,
                        ),
                      ),
                      const Spacer(),
                      const SizedBox(height: 20),
                      Obx(
                        () => InkWell(
                          onTap: controller.toggleAgreed,
                          borderRadius:
                              BorderRadius.circular(AppSpacing.cardRadius),
                          child: Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 14,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.infoBannerSurface,
                              borderRadius: BorderRadius.circular(
                                AppSpacing.cardRadius,
                              ),
                            ),
                            child: Row(
                              children: [
                                AnimatedContainer(
                                  duration: const Duration(milliseconds: 160),
                                  width: 22,
                                  height: 22,
                                  decoration: BoxDecoration(
                                    color: controller.isAgreed.value
                                        ? AppColors.tealAccent
                                        : Colors.transparent,
                                    borderRadius: BorderRadius.circular(6),
                                    border: Border.all(
                                      color: AppColors.tealAccent,
                                      width: 1.4,
                                    ),
                                  ),
                                  child: controller.isAgreed.value
                                      ? const Icon(
                                          Icons.check_rounded,
                                          size: 15,
                                          color: Colors.white,
                                        )
                                      : null,
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    'agree_terms_label'.tr,
                                    style: AppTextStyles.caption(
                                      color: AppColors.textPrimary,
                                      fontSize: 13,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Obx(
                        () => CustomButton.primary(
                          label: 'continue_btn'.tr,
                          onPressed: controller.isAgreed.value
                              ? controller.submitTerms
                              : null,
                        ),
                      ),
                      const SizedBox(height: 68),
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

class _DocumentItemCard extends StatelessWidget {
  const _DocumentItemCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
        decoration: BoxDecoration(
          color: AppColors.surfaceWhite,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.inputBorder, width: 1.0),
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
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: const Color(0xFFD2F3E9),
                borderRadius: BorderRadius.circular(11),
              ),
              child: Icon(
                icon,
                size: 22,
                color: const Color(0xFF0A8F5E),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppTextStyles.fieldLabel(),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: AppTextStyles.caption(
                      color: AppColors.textSecondary,
                      fontSize: 12.5,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.chevron_right_rounded,
              size: 22,
              color: AppColors.textPrimary,
            ),
          ],
        ),
      ),
    );
  }
}
