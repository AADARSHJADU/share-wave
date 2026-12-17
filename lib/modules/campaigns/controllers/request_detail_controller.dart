import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app/core/constants/app_colors.dart';
import '../../../app/routes/app_routes.dart';
import '../models/campaign_model.dart';

class RequestDetailController extends GetxController {
  late final PlacementRequestModel request;

  @override
  void onInit() {
    super.onInit();
    final raw = Get.arguments;
    request = raw is PlacementRequestModel
        ? raw
        : PlacementRequestModel.sampleRequests.first;
  }

  void goBack() {
    Get.back();
  }

  void onPrimaryAction() {
    if (request.status == PlacementRequestStatus.approved) {
      Get.toNamed(AppRoutes.approvedToPost, arguments: request);
      return;
    }
    Get.snackbar(
      'Support',
      'Support ticket opened for ${request.requestId}. Our team responds within 24h.',
      snackPosition: SnackPosition.TOP,
      backgroundColor: AppColors.tealDark,
      colorText: Colors.white,
      margin: const EdgeInsets.all(16),
      borderRadius: 12,
    );
  }
}
