import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import '../../../app/core/constants/app_assets.dart';
import '../../../app/core/constants/app_colors.dart';
import '../../../app/core/constants/app_spacing.dart';
import '../../../app/core/theme/app_text_styles.dart';
import '../../../app/custom_widgets/custom_widgets.dart';
import '../controllers/approved_to_post_controller.dart';

class ApprovedToPostView extends GetView<ApprovedToPostController> {
  const ApprovedToPostView({super.key});

  @override
  Widget build(BuildContext context) {
    final req = controller.request;

    return Scaffold(
      backgroundColor: const Color(0xFFF6FAFA),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.horizontalPage,
          ),
          child: Column(
            children: [
              const SizedBox(height: 12),
              Align(
                alignment: Alignment.centerLeft,
                child: CustomBackButton(onPressed: controller.goBack),
              ),
              const SizedBox(height: 12),
              Image.asset(
                AppAssets.approvedBadge,
                width: 152,
                height: 108,
                fit: BoxFit.contain,
              ),
              const SizedBox(height: 10),
              Text(
                'approved_to_post'.tr,
                textAlign: TextAlign.center,
                style: AppTextStyles.displayTitle(
                  color: AppColors.textPrimary,
                  fontSize: 25,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                req.campaignTitle,
                textAlign: TextAlign.center,
                style: AppTextStyles.bodySubtitle(fontSize: 14),
              ),
              const SizedBox(height: 20),
              // Countdown & Details Card
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppColors.surfaceWhite,
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.045),
                      blurRadius: 14,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFBEEC7),
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(
                          color: const Color(0xFFD5A946),
                          width: 1.0,
                        ),
                      ),
                      child: Column(
                        children: [
                          Text(
                            'time_left_to_post'.tr,
                            style: AppTextStyles.caption(
                              color: AppColors.textPrimary,
                              fontSize: 12.5,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Obx(
                            () => Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 28,
                                vertical: 11,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFFF3A906),
                                borderRadius: BorderRadius.circular(14),
                                boxShadow: [
                                  BoxShadow(
                                    color: AppColors.goldPrimary
                                        .withValues(alpha: 0.25),
                                    blurRadius: 8,
                                    offset: const Offset(0, 3),
                                  ),
                                ],
                              ),
                              child: Text(
                                controller.formattedTimer,
                                style: AppTextStyles.displayTitle(
                                  color: Colors.white,
                                  fontSize: 30,
                                  fontWeight: FontWeight.w800,
                                ).copyWith(letterSpacing: 1.2),
                              ),
                            ),
                          ),
                          const SizedBox(height: 10),
                          RichText(
                            textAlign: TextAlign.center,
                            text: TextSpan(
                              style: AppTextStyles.caption(
                                color: AppColors.textPrimary,
                                fontSize: 12.5,
                              ),
                              children: const [
                                TextSpan(text: 'Post before '),
                                TextSpan(
                                  text: '17 Nov 2026, 12:20 PM',
                                  style: TextStyle(fontWeight: FontWeight.w700),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(14, 14, 14, 16),
                      child: Column(
                        children: [
                          _DetailRow(
                            leading: const Icon(
                              Icons.timer_outlined,
                              size: 16,
                              color: AppColors.tealAccent,
                            ),
                            label: 'Approved at',
                            value: '10:20 AM today',
                          ),
                          const Divider(height: 16, color: AppColors.inputBorder),
                          _DetailRow(
                            leading: SvgPicture.asset(
                              AppAssets.iconCalendar,
                              width: 15,
                              height: 15,
                            ),
                            label: 'Evidence deadline',
                            value: '24 h after your declared posting',
                          ),
                          const Divider(height: 16, color: AppColors.inputBorder),
                          _DetailRow(
                            leading: const Icon(
                              Icons.card_giftcard_rounded,
                              size: 16,
                              color: AppColors.tealAccent,
                            ),
                            label: 'Reward',
                            value: '${req.rewardXaf} XAF after evidence approval',
                          ),
                          const Divider(height: 16, color: AppColors.inputBorder),
                          _DetailRow(
                            leading: SvgPicture.asset(
                              AppAssets.iconSlots,
                              width: 15,
                              height: 15,
                            ),
                            label: 'Daily slot',
                            value: 'Used (3 of 4)',
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 36),
              CustomButton.primary(
                label: 'start_sharing'.tr,
                onPressed: controller.startSharing,
              ),
              const SizedBox(height: 12),
              CustomButton.outlined(
                label: 'get_help'.tr,
                onPressed: controller.onGetHelp,
              ),
              const SizedBox(height: 28),
            ],
          ),
        ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({
    required this.leading,
    required this.label,
    required this.value,
  });

  final Widget leading;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        leading,
        const SizedBox(width: 8),
        Text(
          label,
          style: AppTextStyles.caption(
            color: AppColors.textPrimary,
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            value,
            textAlign: TextAlign.right,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.caption(
              color: AppColors.textSecondary,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
}
