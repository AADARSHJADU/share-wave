import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app/core/constants/app_assets.dart';
import '../../../app/core/constants/app_colors.dart';
import '../../../app/core/theme/app_text_styles.dart';
import '../../../app/custom_widgets/custom_widgets.dart';
import '../controllers/splash_controller.dart';

class SplashView extends GetView<SplashController> {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScreenBackground(
        effect: AppBackgroundEffect.splash,
        child: SizedBox(
          width: double.infinity,
          child: Column(
            children: [
              const Spacer(flex: 3),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 36),
                child: Image.asset(
                  AppAssets.logoWithText,
                  width: (screenWidth * 0.66).clamp(200.0, 290.0),
                  fit: BoxFit.contain,
                ),
              ),
              const Spacer(flex: 4),
              Obx(
                () => _SplashProgressBar(
                  value: controller.progress.value,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'splash_loading'.tr,
                style: AppTextStyles.caption(
                  color: AppColors.textSecondary,
                  fontSize: 13.5,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 44),
            ],
          ),
        ),
      ),
    );
  }
}

class _SplashProgressBar extends StatelessWidget {
  const _SplashProgressBar({required this.value});

  final double value;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 210,
      height: 6,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Container(color: AppColors.progressTrack),
            FractionallySizedBox(
              alignment: Alignment.centerLeft,
              widthFactor: value.clamp(0.0, 1.0),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  gradient: const LinearGradient(
                    colors: [
                      AppColors.tealBright,
                      AppColors.tealAccent,
                      AppColors.tealDark,
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
