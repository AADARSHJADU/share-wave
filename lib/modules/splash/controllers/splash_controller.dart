import 'package:flutter/animation.dart';
import 'package:get/get.dart';
import '../../../app/routes/app_routes.dart';

/// Controls the Splash screen progress animation and initial navigation.
class SplashController extends GetxController with GetSingleTickerProviderStateMixin {
  SplashController({
    this.splashDuration = const Duration(milliseconds: 2200),
    this.autoNavigate = true,
  });

  final Duration splashDuration;
  final bool autoNavigate;

  late final AnimationController animationController;
  final RxDouble progress = 0.0.obs;

  @override
  void onInit() {
    super.onInit();
    animationController = AnimationController(
      vsync: this,
      duration: splashDuration,
    );

    animationController.addListener(() {
      progress.value = Curves.easeInOutCubic.transform(animationController.value);
    });

    animationController.addStatusListener((status) {
      if (status == AnimationStatus.completed && autoNavigate) {
        Get.offNamed(AppRoutes.welcome);
      }
    });

    animationController.forward();
  }

  @override
  void onClose() {
    animationController.dispose();
    super.onClose();
  }
}
