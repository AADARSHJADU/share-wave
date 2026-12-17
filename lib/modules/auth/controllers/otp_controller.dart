import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app/routes/app_routes.dart';
import '../models/otp_arguments.dart';
import 'auth_step_controller.dart';

class OtpController extends GetxController {
  final AuthStepController stepController = Get.find<AuthStepController>();

  final TextEditingController otpController = TextEditingController();
  final FocusNode otpFocusNode = FocusNode();

  late final OtpRouteArguments args;

  final RxInt secondsRemaining = 25.obs;
  final RxBool isSubmitting = false.obs;
  final RxnString otpError = RxnString();

  Timer? _countdownTimer;

  bool get isRegisterFlow => args.mode == OtpFlowMode.register;
  bool get canResend => secondsRemaining.value == 0;

  String get formattedCountdown {
    final secs = secondsRemaining.value.toString().padLeft(2, '0');
    return '00:$secs';
  }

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
    if (isRegisterFlow) {
      stepController.setStep(1);
    }
    startCountdown();
  }

  void startCountdown([int seconds = 25]) {
    _countdownTimer?.cancel();
    secondsRemaining.value = seconds;
    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (secondsRemaining.value <= 1) {
        secondsRemaining.value = 0;
        timer.cancel();
      } else {
        secondsRemaining.value--;
      }
    });
  }

  void onOtpChanged(String value) {
    if (otpError.value != null) {
      otpError.value = null;
    }
  }

  void goBack() {
    if (isRegisterFlow) {
      stepController.setStep(0);
    }
    Get.back();
  }

  Future<void> openResendCodeScreen() async {
    final resent = await Get.toNamed(
      AppRoutes.resendCode,
      arguments: args,
    );
    if (resent == true) {
      otpController.clear();
      otpError.value = null;
      startCountdown();
    }
  }

  Future<void> submitVerify() async {
    final code = otpController.text.replaceAll(RegExp(r'\D'), '');
    if (code.length < 6) {
      otpError.value = 'invalid_otp_message'.tr;
      return;
    }

    otpError.value = null;
    isSubmitting.value = true;
    await Future<void>.delayed(const Duration(milliseconds: 350));
    isSubmitting.value = false;

    if (!isRegisterFlow) {
      // Login flow goes directly to Home screen
      Get.offAllNamed(AppRoutes.home);
      return;
    }

    stepController.setStep(2);
    await Get.toNamed(
      AppRoutes.verificationSuccess,
      arguments: args,
    );
    if (stepController.currentStep.value == 2) {
      stepController.setStep(1);
    }
  }

  @override
  void onClose() {
    _countdownTimer?.cancel();
    otpController.dispose();
    otpFocusNode.dispose();
    super.onClose();
  }
}
