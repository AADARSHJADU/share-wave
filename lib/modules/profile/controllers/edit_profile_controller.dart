import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app/core/constants/app_colors.dart';
import '../../home/controllers/home_controller.dart';

class EditProfileController extends GetxController {
  final HomeController homeController = Get.find<HomeController>();

  late final TextEditingController fullNameController;
  late final TextEditingController phoneController;
  late final TextEditingController locationController;

  @override
  void onInit() {
    super.onInit();
    fullNameController =
        TextEditingController(text: homeController.promoterFullName.value);
    phoneController =
        TextEditingController(text: homeController.promoterPhone.value);
    locationController =
        TextEditingController(text: homeController.promoterCountry.value);
  }

  void goBack() {
    Get.back();
  }

  void updateProfile() {
    final name = fullNameController.text.trim();
    final phone = phoneController.text.trim();
    final location = locationController.text.trim();

    if (name.isEmpty) {
      Get.snackbar(
        'Invalid Name',
        'Please enter your full name.',
        snackPosition: SnackPosition.TOP,
        backgroundColor: AppColors.errorRed,
        colorText: Colors.white,
        margin: const EdgeInsets.all(16),
        borderRadius: 12,
      );
      return;
    }

    homeController.promoterFullName.value = name;
    if (phone.isNotEmpty) homeController.promoterPhone.value = phone;
    if (location.isNotEmpty) homeController.promoterCountry.value = location;

    Get.back();
    Get.snackbar(
      'Profile Updated',
      'Your personal information has been saved.',
      snackPosition: SnackPosition.TOP,
      backgroundColor: AppColors.tealDark,
      colorText: Colors.white,
      margin: const EdgeInsets.all(16),
      borderRadius: 12,
    );
  }

  @override
  void onClose() {
    fullNameController.dispose();
    phoneController.dispose();
    locationController.dispose();
    super.onClose();
  }
}
