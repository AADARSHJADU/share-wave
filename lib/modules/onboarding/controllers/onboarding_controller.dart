import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app/core/constants/app_assets.dart';
import '../../../app/routes/app_routes.dart';
import '../models/onboarding_item_model.dart';

class OnboardingController extends GetxController {
  late final PageController pageController;
  final RxInt currentPage = 0.obs;

  final List<OnboardingItemModel> items = const [
    OnboardingItemModel(
      imagePath: AppAssets.onboardingSpeaker,
      titleKey: 'onboarding_1_title',
      subtitleKey: 'onboarding_1_subtitle',
    ),
    OnboardingItemModel(
      imagePath: AppAssets.onboardingRewards,
      titleKey: 'onboarding_2_title',
      subtitleKey: 'onboarding_2_subtitle',
    ),
  ];

  bool get isLastPage => currentPage.value == items.length - 1;

  @override
  void onInit() {
    super.onInit();
    pageController = PageController();
  }

  void onPageChanged(int index) {
    currentPage.value = index;
  }

  void nextOrContinue() {
    if (isLastPage) {
      Get.toNamed(AppRoutes.register);
      return;
    }
    pageController.nextPage(
      duration: const Duration(milliseconds: 320),
      curve: Curves.easeOutCubic,
    );
  }

  void goBack() {
    if (currentPage.value > 0) {
      pageController.previousPage(
        duration: const Duration(milliseconds: 280),
        curve: Curves.easeOutCubic,
      );
      return;
    }
    Get.back();
  }

  void skipToLogin() {
    Get.toNamed(AppRoutes.register);
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}
