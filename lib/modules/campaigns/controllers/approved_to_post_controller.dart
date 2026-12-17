import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app/core/constants/app_colors.dart';
import '../../../app/routes/app_routes.dart';
import '../models/campaign_model.dart';

class ApprovedToPostController extends GetxController {
  late final PlacementRequestModel request;

  // 01:35:00 default countdown (5700 seconds)
  final RxInt remainingSeconds = 5700.obs;
  Timer? _timer;

  String get formattedTimer {
    final total = remainingSeconds.value;
    final hours = (total ~/ 3600).toString().padLeft(2, '0');
    final mins = ((total % 3600) ~/ 60).toString().padLeft(2, '0');
    final secs = (total % 60).toString().padLeft(2, '0');
    return '$hours:$mins:$secs';
  }

  @override
  void onInit() {
    super.onInit();
    final raw = Get.arguments;
    request = raw is PlacementRequestModel
        ? raw
        : PlacementRequestModel.sampleRequests[1];

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (remainingSeconds.value <= 1) {
        remainingSeconds.value = 0;
        timer.cancel();
      } else {
        remainingSeconds.value--;
      }
    });
  }

  void goBack() {
    Get.back();
  }

  void startSharing() {
    Get.toNamed(AppRoutes.postingDeclaration, arguments: request);
  }

  void onGetHelp() {
    Get.snackbar(
      'Help & Instructions',
      'Tap Start Sharing to download or share the approved creative to your WhatsApp Status before the countdown ends.',
      snackPosition: SnackPosition.TOP,
      backgroundColor: AppColors.tealDark,
      colorText: Colors.white,
      margin: const EdgeInsets.all(16),
      borderRadius: 12,
    );
  }

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }
}
