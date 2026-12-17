import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app/core/constants/app_colors.dart';
import '../models/otp_arguments.dart';
import 'auth_step_controller.dart';

class ResendCodeController extends GetxController {
  final AuthStepController stepController = Get.find<AuthStepController>();
  late final OtpRouteArguments args;
  final RxBool isResending = false.obs;

  @override
  void onInit() {
    super.onInit();
    final rawArgs = Get.arguments;
    if (rawArgs is OtpRouteArguments) {
      args = rawArgs;
    } else {
      args = const OtpRouteArguments(
        formattedPhone: '+237 6XX XXX XXX',
        mode: OtpFlowMode.login,
      );
    }
  }

  void goBack() {
    Get.back();
  }

  void changeMobileNumber() {
    if (args.mode == OtpFlowMode.register) {
      stepController.setStep(0);
    }
    // Pop Resend screen and OTP screen back to phone entry
    Get.back();
    Get.back();
  }

  Future<void> resendOtp() async {
    isResending.value = true;
    await Future<void>.delayed(const Duration(milliseconds: 450));
    isResending.value = false;

    Get.back(result: true);
    Get.snackbar(
      'otp_resent_title'.tr,
      'otp_resent_message'.trParams({'phone': args.formattedPhone}),
      snackPosition: SnackPosition.TOP,
      backgroundColor: AppColors.tealDark,
      colorText: Colors.white,
      margin: const EdgeInsets.all(16),
      borderRadius: 12,
    );
  }
}
