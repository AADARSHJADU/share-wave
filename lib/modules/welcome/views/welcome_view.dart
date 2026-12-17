import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app/core/constants/app_assets.dart';
import '../../../app/core/constants/app_colors.dart';
import '../../../app/core/constants/app_spacing.dart';
import '../../../app/core/localization/language_controller.dart';
import '../../../app/core/theme/app_text_styles.dart';
import '../../../app/custom_widgets/custom_widgets.dart';
import '../controllers/welcome_controller.dart';

class WelcomeView extends GetView<WelcomeController> {
  const WelcomeView({super.key});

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
              const SizedBox(height: 14),
              Align(
                alignment: Alignment.centerRight,
                child: Obx(
                  () => _LanguagePillButton(
                    currentLanguage:
                        controller.languageController.currentLanguage.value,
                    onSelected: controller.selectLanguage,
                  ),
                ),
              ),
              const SizedBox(height: 18),
              Expanded(
                flex: 5,
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 320),
                    child: Image.asset(
                      AppAssets.welcomePhone,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'welcome_title_line1'.tr,
                textAlign: TextAlign.center,
                style: AppTextStyles.displayTitle(
                  color: AppColors.textPrimary,
                  fontSize: 28,
                ),
              ),
              Text(
                'welcome_title_line2'.tr,
                textAlign: TextAlign.center,
                style: AppTextStyles.displayTitle(
                  color: AppColors.textBrandTeal,
                  fontSize: 28,
                ),
              ),
              const SizedBox(height: 14),
              Text(
                'welcome_subtitle'.tr,
                textAlign: TextAlign.center,
                style: AppTextStyles.bodySubtitle(fontSize: 14.5),
              ),
              const SizedBox(height: 28),
              CustomButton.primary(
                label: 'get_started'.tr,
                onPressed: controller.goToOnboarding,
              ),
              const SizedBox(height: 14),
              CustomButton.outlined(
                label: 'login'.tr,
                onPressed: controller.goToLogin,
              ),
              const SizedBox(height: 28),
            ],
          ),
        ),
      ),
    );
  }
}

class _LanguagePillButton extends StatelessWidget {
  const _LanguagePillButton({
    required this.currentLanguage,
    required this.onSelected,
  });

  final AppLanguage currentLanguage;
  final ValueChanged<AppLanguage> onSelected;

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<AppLanguage>(
      onSelected: onSelected,
      color: AppColors.surfaceWhite,
      elevation: 6,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      itemBuilder: (_) => AppLanguage.values
          .map(
            (lang) => PopupMenuItem<AppLanguage>(
              value: lang,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    lang.translationKey.tr,
                    style: AppTextStyles.chipLabel(
                      color: lang == currentLanguage
                          ? AppColors.textBrandTeal
                          : AppColors.textPrimary,
                      fontWeight: lang == currentLanguage
                          ? FontWeight.w700
                          : FontWeight.w500,
                    ),
                  ),
                  if (lang == currentLanguage) ...[
                    const SizedBox(width: 8),
                    const Icon(
                      Icons.check_rounded,
                      size: 16,
                      color: AppColors.tealAccent,
                    ),
                  ],
                ],
              ),
            ),
          )
          .toList(),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
        decoration: BoxDecoration(
          color: AppColors.mintPillSurface,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              currentLanguage.translationKey.tr,
              style: AppTextStyles.chipLabel(
                color: AppColors.textPrimary,
                fontSize: 13.5,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(width: 4),
            const Icon(
              Icons.keyboard_arrow_down_rounded,
              size: 18,
              color: AppColors.textPrimary,
            ),
          ],
        ),
      ),
    );
  }
}
