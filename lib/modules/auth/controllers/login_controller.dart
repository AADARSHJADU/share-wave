import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app/core/constants/app_colors.dart';
import '../../../app/routes/app_routes.dart';
import '../models/country_code_model.dart';
import '../models/otp_arguments.dart';
import '../widgets/country_picker_sheet.dart';

class LoginController extends GetxController {
  final TextEditingController phoneController = TextEditingController();
  final FocusNode phoneFocusNode = FocusNode();

  final Rx<CountryCodeModel> selectedCountry = CountryCodeModel.cameroon.obs;
  final RxBool isSubmitting = false.obs;
  final RxnString phoneError = RxnString();

  void goBack() {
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

  Future<void> submitSendCode() async {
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

    Get.toNamed(
      AppRoutes.otpVerification,
      arguments: OtpRouteArguments(
        formattedPhone: formattedPhone,
        mode: OtpFlowMode.login,
      ),
    );
  }

  void onRecoverAccountTap() {
    Get.snackbar(
      'recover_title'.tr,
      'recover_message'.tr,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: AppColors.textPrimary,
      colorText: Colors.white,
      margin: const EdgeInsets.all(16),
      borderRadius: 12,
    );
  }

  @override
  void onClose() {
    phoneController.dispose();
    phoneFocusNode.dispose();
    super.onClose();
  }
}
