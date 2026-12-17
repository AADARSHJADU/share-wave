import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../app/core/constants/app_colors.dart';
import '../../../../app/core/constants/app_spacing.dart';
import '../../../../app/core/theme/app_text_styles.dart';
import '../../../../app/custom_widgets/custom_widgets.dart';
import '../../controllers/home_controller.dart';

class EarningsTab extends GetView<HomeController> {
  const EarningsTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFF6FAFA),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.horizontalPage,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 12),
              Center(
                child: Text(
                  'nav_earnings'.tr,
                  style: AppTextStyles.displayTitle(
                    fontSize: 19,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  gradient: AppColors.primaryButtonGradient,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Obx(
                  () => Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'available_for_withdrawal'.tr,
                        style: AppTextStyles.caption(
                          color: Colors.white.withValues(alpha: 0.85),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        '${controller.availableBalanceXaf.value} XAF',
                        style: AppTextStyles.displayTitle(
                          color: Colors.white,
                          fontSize: 28,
                        ),
                      ),
                      const SizedBox(height: 14),
                      CustomButton.outlined(
                        label: 'request_withdrawal'.tr,
                        onPressed: controller.onWithdrawTap,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
