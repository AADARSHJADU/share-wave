import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import '../../../app/core/constants/app_assets.dart';
import '../../../app/core/constants/app_colors.dart';
import '../../../app/core/constants/app_spacing.dart';
import '../../../app/core/theme/app_text_styles.dart';
import '../../../app/custom_widgets/custom_widgets.dart';
import '../../home/controllers/home_controller.dart';

class NotificationSettingsView extends GetView<HomeController> {
  const NotificationSettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6FAFA),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.horizontalPage,
          ),
          child: Column(
            children: [
              const SizedBox(height: 12),
              Row(
                children: [
                  CustomBackButton(onPressed: () => Get.back()),
                  Expanded(
                    child: Text(
                      'notifications_title'.tr,
                      textAlign: TextAlign.center,
                      style: AppTextStyles.displayTitle(
                        color: AppColors.textPrimary,
                        fontSize: 19,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  const SizedBox(width: 40),
                ],
              ),
              const SizedBox(height: 28),
              Obx(
                () => _NotificationToggleTile(
                  svgAsset: AppAssets.iconCampaignsGreen,
                  title: 'campaign_alerts'.tr,
                  isEnabled: controller.campaignAlertsEnabled.value,
                  onToggle: controller.toggleCampaignAlerts,
                ),
              ),
              const SizedBox(height: 14),
              Obx(
                () => _NotificationToggleTile(
                  svgAsset: AppAssets.iconPlacementsGreen,
                  title: 'placement_updates'.tr,
                  isEnabled: controller.placementUpdatesEnabled.value,
                  onToggle: controller.togglePlacementUpdates,
                ),
              ),
              const SizedBox(height: 14),
              Obx(
                () => _NotificationToggleTile(
                  svgAsset: AppAssets.iconCardGreen,
                  title: 'earnings_and_payments'.tr,
                  isEnabled: controller.earningsPaymentsEnabled.value,
                  onToggle: controller.toggleEarningsPayments,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NotificationToggleTile extends StatelessWidget {
  const _NotificationToggleTile({
    required this.svgAsset,
    required this.title,
    required this.isEnabled,
    required this.onToggle,
  });

  final String svgAsset;
  final String title;
  final bool isEnabled;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      decoration: BoxDecoration(
        color: AppColors.surfaceWhite,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: const Color(0xFFD2F3E9),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Center(
              child: SvgPicture.asset(svgAsset, width: 20, height: 20),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              title,
              style: AppTextStyles.fieldLabel().copyWith(fontSize: 14),
            ),
          ),
          InkWell(
            onTap: onToggle,
            borderRadius: BorderRadius.circular(16),
            child: SvgPicture.asset(
              isEnabled ? AppAssets.toggleOn : AppAssets.toggleOff,
              width: 44,
              height: 27,
            ),
          ),
        ],
      ),
    );
  }
}
