import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../../app/core/constants/app_colors.dart';
import '../../../app/routes/app_routes.dart';
import '../../home/controllers/home_controller.dart';
import '../models/campaign_model.dart';

class CampaignDetailsController extends GetxController {
  late final CampaignModel campaign;
  final RxInt selectedSegment = 0.obs; // 0: Campaign Details, 1: Instructions
  final RxBool isSubmitting = false.obs;

  @override
  void onInit() {
    super.onInit();
    final raw = Get.arguments;
    campaign = raw is CampaignModel
        ? raw
        : CampaignModel.sampleCampaigns.first;
  }

  void goBack() {
    Get.back();
  }

  void selectSegment(int index) {
    selectedSegment.value = index;
  }

  Future<void> copyText(String text, String label) async {
    await Clipboard.setData(ClipboardData(text: text));
    Get.snackbar(
      'Copied',
      '$label copied to clipboard.',
      snackPosition: SnackPosition.TOP,
      backgroundColor: AppColors.tealDark,
      colorText: Colors.white,
      margin: const EdgeInsets.all(16),
      borderRadius: 12,
    );
  }

  Future<void> requestToAdvertise() async {
    if (campaign.isFull) return;
    isSubmitting.value = true;
    await Future<void>.delayed(const Duration(milliseconds: 350));
    isSubmitting.value = false;

    final homeController = Get.find<HomeController>();
    final createdRequest = homeController.submitPlacementRequest(campaign);

    Get.offNamed(
      AppRoutes.requestSubmitted,
      arguments: {
        'campaign': campaign,
        'request': createdRequest,
      },
    );
  }
}
