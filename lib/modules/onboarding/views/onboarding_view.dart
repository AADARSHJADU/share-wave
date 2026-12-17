import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app/core/constants/app_colors.dart';
import '../../../app/core/constants/app_spacing.dart';
import '../../../app/core/theme/app_text_styles.dart';
import '../../../app/custom_widgets/custom_widgets.dart';
import '../controllers/onboarding_controller.dart';
import '../models/onboarding_item_model.dart';

class OnboardingView extends GetView<OnboardingController> {
  const OnboardingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScreenBackground(
        effect: AppBackgroundEffect.softCurves,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.horizontalPage,
          ),
          child: Column(
            children: [
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CustomBackButton(onPressed: controller.goBack),
                  TextButton(
                    onPressed: controller.skipToLogin,
                    style: TextButton.styleFrom(
                      foregroundColor: AppColors.textBrandTeal,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                    ),
                    child: Text(
                      'skip'.tr,
                      style: AppTextStyles.chipLabel(
                        color: AppColors.textBrandTeal,
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              Expanded(
                child: PageView.builder(
                  controller: controller.pageController,
                  itemCount: controller.items.length,
                  onPageChanged: controller.onPageChanged,
                  itemBuilder: (context, index) {
                    return _OnboardingSlide(item: controller.items[index]);
                  },
                ),
              ),
              Obx(
                () => _OnboardingDotIndicator(
                  count: controller.items.length,
                  activeIndex: controller.currentPage.value,
                ),
              ),
              const SizedBox(height: 28),
              Obx(
                () => CustomButton.primary(
                  label: controller.isLastPage
                      ? 'continue_btn'.tr
                      : 'next'.tr,
                  onPressed: controller.nextOrContinue,
                ),
              ),
              const SizedBox(height: 44),
            ],
          ),
        ),
      ),
    );
  }
}

class _OnboardingSlide extends StatelessWidget {
  const _OnboardingSlide({required this.item});

  final OnboardingItemModel item;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Flexible(
          flex: 5,
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 320, maxHeight: 310),
              child: Image.asset(
                item.imagePath,
                fit: BoxFit.contain,
              ),
            ),
          ),
        ),
        const SizedBox(height: 22),
        Text(
          item.titleKey.tr,
          textAlign: TextAlign.center,
          style: AppTextStyles.displayTitle(
            color: AppColors.textPrimary,
            fontSize: 28,
          ),
        ),
        const SizedBox(height: 14),
        Text(
          item.subtitleKey.tr,
          textAlign: TextAlign.center,
          style: AppTextStyles.bodySubtitle(fontSize: 14.5),
        ),
        const SizedBox(height: 12),
      ],
    );
  }
}

class _OnboardingDotIndicator extends StatelessWidget {
  const _OnboardingDotIndicator({
    required this.count,
    required this.activeIndex,
  });

  final int count;
  final int activeIndex;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(count, (index) {
        final isActive = index == activeIndex;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          margin: const EdgeInsets.symmetric(horizontal: 6),
          width: 11,
          height: 11,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isActive ? AppColors.tealAccent : AppColors.dotInactive,
          ),
        );
      }),
    );
  }
}
