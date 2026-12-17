import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app/core/constants/app_colors.dart';
import '../../../app/core/constants/app_spacing.dart';
import '../../../app/core/theme/app_text_styles.dart';
import '../../../app/custom_widgets/custom_widgets.dart';
import '../controllers/register_controller.dart';

class RegisterView extends GetView<RegisterController> {
  const RegisterView({super.key});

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
                      const SizedBox(height: 36),
                      IntrinsicWidth(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Align(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                'create_your_account'.tr,
                                style: AppTextStyles.loginTitle(),
                              ),
                            ),
                            const CustomGoldSwoosh(width: 138, height: 11),
                          ],
                        ),
                      ),
                      const SizedBox(height: 14),
                      Text(
                        'create_account_subtitle'.tr,
                        style: AppTextStyles.bodySubtitle(fontSize: 14.5),
                      ),
                      const SizedBox(height: 34),
                      Row(
                        children: [
                          const Icon(
                            Icons.phone_in_talk_outlined,
                            size: 18,
                            color: AppColors.textPrimary,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'mobile_number'.tr,
                            style: AppTextStyles.fieldLabel(),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Obx(
                        () => CustomPhoneField(
                          controller: controller.phoneController,
                          focusNode: controller.phoneFocusNode,
                          dialCode: controller.selectedCountry.value.dialCode,
                          flagEmoji: controller.selectedCountry.value.flagEmoji,
                          useCameroonVector:
                              controller.selectedCountry.value.useCameroonVector,
                          hintText: 'enter_mobile_number'.tr,
                          hasError: controller.phoneError.value != null,
                          onCountryTap: () =>
                              controller.openCountryPicker(context),
                          onChanged: controller.onPhoneChanged,
                        ),
                      ),
                      Obx(() {
                        final error = controller.phoneError.value;
                        if (error == null) return const SizedBox.shrink();
                        return Padding(
                          padding: const EdgeInsets.only(top: 6, left: 4),
                          child: Text(
                            error,
                            style: AppTextStyles.caption(
                              color: AppColors.errorRed,
                              fontSize: 12.5,
                            ),
                          ),
                        );
                      }),
                      const SizedBox(height: 16),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 16,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.infoBannerSurface,
                          borderRadius: BorderRadius.circular(
                            AppSpacing.cardRadius,
                          ),
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.verified_user_rounded,
                              size: 20,
                              color: AppColors.tealAccent,
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                'register_sms_banner'.tr,
                                style: AppTextStyles.infoBanner(),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Spacer(),
                      const SizedBox(height: 28),
                      Obx(
                        () => CustomButton.primary(
                          label: 'continue_btn'.tr,
                          isLoading: controller.isSubmitting.value,
                          onPressed: controller.submitContinue,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Center(
                        child: _AlreadyHaveAccountText(
                          onTap: controller.goToLogin,
                        ),
                      ),
                      const SizedBox(height: 80),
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

class _AlreadyHaveAccountText extends StatefulWidget {
  const _AlreadyHaveAccountText({required this.onTap});

  final VoidCallback onTap;

  @override
  State<_AlreadyHaveAccountText> createState() =>
      _AlreadyHaveAccountTextState();
}

class _AlreadyHaveAccountTextState extends State<_AlreadyHaveAccountText> {
  late final TapGestureRecognizer _tapRecognizer;

  @override
  void initState() {
    super.initState();
    _tapRecognizer = TapGestureRecognizer()..onTap = widget.onTap;
  }

  @override
  void dispose() {
    _tapRecognizer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RichText(
      textAlign: TextAlign.center,
      text: TextSpan(
        style: AppTextStyles.caption(
          color: AppColors.textSecondary,
          fontSize: 13.5,
          fontWeight: FontWeight.w500,
        ),
        children: [
          TextSpan(text: 'already_have_account'.tr),
          TextSpan(
            text: 'log_in_link'.tr,
            style: AppTextStyles.caption(
              color: AppColors.tealAccent,
              fontSize: 13.5,
              fontWeight: FontWeight.w700,
            ),
            recognizer: _tapRecognizer,
          ),
        ],
      ),
    );
  }
}
