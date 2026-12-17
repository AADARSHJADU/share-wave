import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app/core/constants/app_colors.dart';

class CreateTicketController extends GetxController {
  final TextEditingController categoryController =
      TextEditingController(text: 'Technical issue');
  final TextEditingController subjectController =
      TextEditingController(text: 'Unable to upload evidence');
  final TextEditingController descriptionController = TextEditingController(
    text: 'The upload stops at 80% for claim CLM-784321. Please help.',
  );

  final RxInt descriptionLength = 60.obs;
  final RxBool hasScreenshot = false.obs;
  final RxBool isSubmitting = false.obs;

  @override
  void onInit() {
    super.onInit();
    descriptionLength.value = descriptionController.text.length;
  }

  void goBack() => Get.back();

  void onDescriptionChanged(String val) {
    descriptionLength.value = val.length;
  }

  void toggleAttachScreenshot() {
    hasScreenshot.toggle();
    Get.snackbar(
      hasScreenshot.value ? 'Screenshot Attached' : 'Screenshot Removed',
      hasScreenshot.value
          ? 'evidence_upload_error_screenshot.png attached.'
          : 'Attachment cleared.',
      snackPosition: SnackPosition.TOP,
      backgroundColor: AppColors.tealDark,
      colorText: Colors.white,
      margin: const EdgeInsets.all(16),
      borderRadius: 12,
    );
  }

  Future<void> submitTicket() async {
    if (subjectController.text.trim().isEmpty ||
        descriptionController.text.trim().isEmpty) {
      Get.snackbar(
        'Missing Fields',
        'Please enter both a subject and description.',
        snackPosition: SnackPosition.TOP,
        backgroundColor: AppColors.errorRed,
        colorText: Colors.white,
        margin: const EdgeInsets.all(16),
        borderRadius: 12,
      );
      return;
    }

    isSubmitting.value = true;
    await Future<void>.delayed(const Duration(milliseconds: 400));
    isSubmitting.value = false;

    Get.back();
    Get.snackbar(
      'Ticket Submitted',
      'Support ticket created. Our team will respond shortly.',
      snackPosition: SnackPosition.TOP,
      backgroundColor: AppColors.tealDark,
      colorText: Colors.white,
      margin: const EdgeInsets.all(16),
      borderRadius: 12,
    );
  }

  @override
  void onClose() {
    categoryController.dispose();
    subjectController.dispose();
    descriptionController.dispose();
    super.onClose();
  }
}
