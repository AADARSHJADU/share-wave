import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app/core/constants/app_colors.dart';
import '../../../app/core/constants/app_spacing.dart';
import '../../../app/core/theme/app_text_styles.dart';
import '../../../app/custom_widgets/custom_widgets.dart';
import '../controllers/resend_code_controller.dart';

class ResendCodeView extends GetView<ResendCodeController> {
  const ResendCodeView({super.key});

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
              CustomBackButton(onPressed: controller.goBack),
              const SizedBox(height: 36),
              IntrinsicWidth(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'resend_verification_title'.tr,
                        style: AppTextStyles.loginTitle(),
                      ),
                    ),
                    const CustomGoldSwoosh(width: 132, height: 11),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'didnt_receive_otp'.tr,
                style: AppTextStyles.bodySubtitle(
                  color: AppColors.textSecondary,
                  fontSize: 16.5,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'tap_below_new_code'.tr,
                style: AppTextStyles.bodySubtitle(fontSize: 14.5),
              ),
              const SizedBox(height: 6),
              Text(
                controller.args.formattedPhone,
                style: AppTextStyles.fieldLabel(
                  color: AppColors.textPrimary,
                ).copyWith(fontSize: 16),
              ),
              const SizedBox(height: 44),
              Obx(
                () => CustomButton.primary(
                  label: 'resend_otp'.tr,
                  isLoading: controller.isResending.value,
                  onPressed: controller.resendOtp,
                ),
              ),
              const SizedBox(height: 16),
              Center(
                child: TextButton(
                  onPressed: controller.changeMobileNumber,
                  child: Text(
                    'change_mobile_number'.tr,
                    style: AppTextStyles.caption(
                      color: AppColors.tealAccent,
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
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
