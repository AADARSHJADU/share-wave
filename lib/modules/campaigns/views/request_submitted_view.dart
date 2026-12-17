import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import '../../../app/core/constants/app_assets.dart';
import '../../../app/core/constants/app_colors.dart';
import '../../../app/core/constants/app_spacing.dart';
import '../../../app/core/theme/app_text_styles.dart';
import '../../../app/custom_widgets/custom_widgets.dart';
import '../controllers/request_submitted_controller.dart';

class RequestSubmittedView extends GetView<RequestSubmittedController> {
  const RequestSubmittedView({super.key});

  @override
  Widget build(BuildContext context) {
    final c = controller.campaign;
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
              const SizedBox(height: 18),
              Image.asset(
                AppAssets.requestSubmitted,
                width: 170,
                height: 140,
                fit: BoxFit.contain,
              ),
              const SizedBox(height: 18),
              Text(
                'request_submitted_title'.tr,
                textAlign: TextAlign.center,
                style: AppTextStyles.displayTitle(
                  color: AppColors.textPrimary,
                  fontSize: 27,
                  height: 1.18,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'request_submitted_subtitle'.tr,
                textAlign: TextAlign.center,
                style: AppTextStyles.bodySubtitle(fontSize: 13.5),
              ),
              const SizedBox(height: 22),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.surfaceWhite,
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.04),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CampaignArtworkCard(
                          artwork: c.artwork,
                          width: 72,
                          height: 76,
                          borderRadius: 12,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                c.title,
                                style: AppTextStyles.fieldLabel().copyWith(
                                  fontSize: 13.5,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                c.advertiser,
                                style: AppTextStyles.caption(
                                  color: const Color(0xFFE66A2B),
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 3,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFD7F2EA),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  c.category,
                                  style: AppTextStyles.caption(
                                    color: AppColors.tealDark,
                                    fontSize: 10.5,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 6),
                        RewardBadgeCard(rewardXaf: c.rewardXaf),
                      ],
                    ),
                    const SizedBox(height: 14),
                    _SummaryRow(
                      svgAsset: AppAssets.iconCampaignCode,
                      label: 'Request ID',
                      value: req.requestId,
                    ),
                    const Divider(height: 16, color: AppColors.inputBorder),
                    _SummaryRow(
                      svgAsset: AppAssets.iconCalendar,
                      label: 'Submitted On',
                      value: c.deadline,
                    ),
                    const Divider(height: 16, color: AppColors.inputBorder),
                    Row(
                      children: [
                        const Icon(
                          Icons.hourglass_empty_rounded,
                          size: 16,
                          color: AppColors.tealAccent,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Status',
                          style: AppTextStyles.caption(
                            color: AppColors.textPrimary,
                            fontSize: 12.5,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Align(
                            alignment: Alignment.centerRight,
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFFBE99F),
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: Text(
                                  'Awaiting Posting Approval',
                                  style: AppTextStyles.caption(
                                    color: const Color(0xFF7D5200),
                                    fontSize: 11,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              CustomButton.primary(
                label: 'view_my_request'.tr,
                onPressed: controller.viewMyRequest,
              ),
              const SizedBox(height: 12),
              CustomButton.outlined(
                label: 'back_to_campaigns'.tr,
                onPressed: controller.backToCampaigns,
              ),
              const SizedBox(height: 28),
            ],
          ),
        ),
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({
    required this.svgAsset,
    required this.label,
    required this.value,
  });

  final String svgAsset;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SvgPicture.asset(svgAsset, width: 15, height: 15),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.caption(
              color: AppColors.textPrimary,
              fontSize: 12.5,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          value,
          style: AppTextStyles.caption(
            color: AppColors.textSecondary,
            fontSize: 12.5,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
