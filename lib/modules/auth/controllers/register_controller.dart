import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app/routes/app_routes.dart';
import '../models/country_code_model.dart';
import '../models/otp_arguments.dart';
import '../widgets/country_picker_sheet.dart';
import 'auth_step_controller.dart';

class RegisterController extends GetxController {
  final AuthStepController stepController = Get.find<AuthStepController>();

  final TextEditingController phoneController = TextEditingController();
  final FocusNode phoneFocusNode = FocusNode();

  final Rx<CountryCodeModel> selectedCountry = CountryCodeModel.cameroon.obs;
  final RxBool isSubmitting = false.obs;
  final RxnString phoneError = RxnString();

  @override
  void onInit() {
    super.onInit();
    stepController.setStep(0);
  }

  void goBack() {
    stepController.reset();
    Get.back();
  }

  void onPhoneChanged(String value) {
    if (phoneError.value != null) {
      phoneError.value = null;
    }
  }

  void openCountryPicker(BuildContext context) {
    showCountryCodePickerSheet(
      context: context,
      currentCountry: selectedCountry.value,
      onSelected: (country) => selectedCountry.value = country,
    );
  }

  Future<void> submitContinue() async {
    final digits = phoneController.text.replaceAll(RegExp(r'\D'), '');
    if (digits.length < 8) {
      phoneError.value = 'invalid_phone_message'.tr;
      return;
    }

    phoneError.value = null;
    isSubmitting.value = true;
    await Future<void>.delayed(const Duration(milliseconds: 350));
    isSubmitting.value = false;

    final formattedPhone = formatDisplayPhone(
      selectedCountry.value.dialCode,
      digits,
    );

    stepController.setStep(1);
    await Get.toNamed(
      AppRoutes.otpVerification,
      arguments: OtpRouteArguments(
        formattedPhone: formattedPhone,
        mode: OtpFlowMode.register,
      ),
    );
    // Restore step 0 if user navigates back from OTP without completing
    if (stepController.currentStep.value == 1) {
      stepController.setStep(0);
    }
  }

  void goToLogin() {
    Get.offNamed(AppRoutes.login);
  }

  @override
  void onClose() {
    phoneController.dispose();
    phoneFocusNode.dispose();
    super.onClose();
  }
}
