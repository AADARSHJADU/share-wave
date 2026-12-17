import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app/core/constants/app_colors.dart';
import '../../../app/core/constants/app_spacing.dart';
import '../../../app/core/theme/app_text_styles.dart';
import '../../../app/custom_widgets/custom_widgets.dart';
import '../controllers/choose_interests_controller.dart';
import '../models/interest_category_model.dart';

class ChooseInterestsView extends GetView<ChooseInterestsController> {
  const ChooseInterestsView({super.key});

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
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CustomBackButton(onPressed: controller.goBack),
                  Obx(
                    () => CustomStepBar(
                      totalSteps: 4,
                      currentStep: controller.stepController.currentStep.value,
                    ),
                  ),
                  const SizedBox(width: 40),
                ],
              ),
              const SizedBox(height: 28),
              IntrinsicWidth(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'choose_interests_title'.tr,
                        style: AppTextStyles.loginTitle(),
                      ),
                    ),
                    const CustomGoldSwoosh(width: 132, height: 11),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'choose_interests_subtitle'.tr,
                style: AppTextStyles.bodySubtitle(fontSize: 14.5),
              ),
              const SizedBox(height: 16),
              Center(
                child: Obx(
                  () => Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 7,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.mintPillSurface,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      'selected_counter'.trParams({
                        'count': '${controller.selectedCount}',
                        'max': '${ChooseInterestsController.maxSelections}',
                      }),
                      style: AppTextStyles.chipLabel(
                        color: AppColors.textBrandTeal,
                        fontSize: 13.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: GridView.builder(
                  padding: const EdgeInsets.only(bottom: 12),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 1.48,
                  ),
                  itemCount: controller.categories.length,
                  itemBuilder: (context, index) {
                    final category = controller.categories[index];
                    return Obx(
                      () => _InterestCategoryCard(
                        category: category,
                        isSelected: controller.isSelected(category.id),
                        onTap: () => controller.toggleCategory(category.id),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 12),
              Obx(
                () => CustomButton.primary(
                  label: 'continue_btn'.tr,
                  onPressed:
                      controller.canSubmit ? controller.submitInterests : null,
                ),
              ),
              const SizedBox(height: 62),
            ],
          ),
        ),
      ),
    );
  }
}

class _InterestCategoryCard extends StatelessWidget {
  const _InterestCategoryCard({
    required this.category,
    required this.isSelected,
    required this.onTap,
  });

  final InterestCategoryModel category;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected
              ? const Color(0xFFDDF5EE)
              : AppColors.surfaceWhite,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isSelected ? AppColors.tealAccent : AppColors.inputBorder,
            width: isSelected ? 1.3 : 1.0,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.03),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Stack(
          children: [
            if (isSelected)
              const Positioned(
                top: 0,
                right: 0,
                child: Icon(
                  Icons.check_circle_rounded,
                  size: 18,
                  color: AppColors.tealAccent,
                ),
              ),
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    category.emoji,
                    style: const TextStyle(fontSize: 25),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    category.titleKey.tr,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.chipLabel(
                      color: AppColors.textPrimary,
                      fontSize: 11.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
