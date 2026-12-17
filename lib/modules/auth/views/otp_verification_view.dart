import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app/core/constants/app_colors.dart';
import '../../../app/core/constants/app_spacing.dart';
import '../../../app/core/theme/app_text_styles.dart';
import '../../../app/custom_widgets/custom_widgets.dart';
import '../controllers/otp_controller.dart';

class OtpVerificationView extends GetView<OtpController> {
  const OtpVerificationView({super.key});

  @override
  Widget build(BuildContext context) {
    final isRegister = controller.isRegisterFlow;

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
                      if (isRegister)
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
                      const SizedBox(height: 36),
                      IntrinsicWidth(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Align(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                isRegister
                                    ? 'verify_mobile_title'.tr
                                    : 'enter_code_title'.tr,
                                style: AppTextStyles.loginTitle(),
                              ),
                            ),
                            const CustomGoldSwoosh(width: 132, height: 11),
                          ],
                        ),
                      ),
                      const SizedBox(height: 14),
                      Text(
                        'otp_sent_subtitle'.tr,
                        style: AppTextStyles.bodySubtitle(fontSize: 14.5),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        controller.args.formattedPhone,
                        style: AppTextStyles.fieldLabel(
                          color: AppColors.textPrimary,
                        ).copyWith(fontSize: 16),
                      ),
                      const SizedBox(height: 28),
                      Obx(
                        () => CustomOtpField(
                          controller: controller.otpController,
                          focusNode: controller.otpFocusNode,
                          hasError: controller.otpError.value != null,
                          onChanged: controller.onOtpChanged,
                        ),
                      ),
                      Obx(() {
                        final error = controller.otpError.value;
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
                      Center(
                        child: Obx(
                          () => GestureDetector(
                            onTap: controller.openResendCodeScreen,
                            child: RichText(
                              textAlign: TextAlign.center,
                              text: TextSpan(
                                style: AppTextStyles.caption(
                                  color: AppColors.textSecondary,
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w500,
                                ),
                                children: [
                                  TextSpan(text: 'didnt_receive_code'.tr),
                                  TextSpan(
                                    text: controller.canResend
                                        ? 'resend_code_cta'.tr
                                        : 'resend_in'.trParams({
                                            'time':
                                                controller.formattedCountdown,
                                          }),
                                    style: AppTextStyles.caption(
                                      color: AppColors.tealAccent,
                                      fontSize: 13.5,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                      const Spacer(),
                      const SizedBox(height: 28),
                      Obx(
                        () => CustomButton.primary(
                          label: isRegister
                              ? 'verify_and_continue'.tr
                              : 'verify_and_login'.tr,
                          isLoading: controller.isSubmitting.value,
                          onPressed: controller.submitVerify,
                        ),
                      ),
                      if (isRegister) ...[
                        const SizedBox(height: 16),
                        Center(
                          child: TextButton(
                            onPressed: controller.goBack,
                            child: Text(
                              'change_mobile_number'.tr,
                              style: AppTextStyles.caption(
                                color: AppColors.tealAccent,
                                fontSize: 13.5,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 62),
                      ] else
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
