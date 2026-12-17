import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import '../../../app/core/constants/app_assets.dart';
import '../../../app/core/constants/app_colors.dart';
import '../../../app/core/theme/app_text_styles.dart';
import '../../../app/custom_widgets/custom_widgets.dart';
import '../controllers/campaign_details_controller.dart';

class CampaignDetailsView extends GetView<CampaignDetailsController> {
  const CampaignDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    final campaign = controller.campaign;

    return Scaffold(
      backgroundColor: const Color(0xFFF6FAFA),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CustomBackButton(onPressed: controller.goBack),
                  Expanded(
                    child: Text(
                      'campaign_details'.tr,
                      textAlign: TextAlign.center,
                      style: AppTextStyles.displayTitle(
                        color: AppColors.textPrimary,
                        fontSize: 19,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  const SizedBox(width: 40),
                ],
              ),
              const SizedBox(height: 16),
              // Hero Campaign Card
              Container(
                padding: const EdgeInsets.all(12),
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
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CampaignArtworkCard(
                      artwork: campaign.artwork,
                      width: double.infinity,
                      height: 174,
                      borderRadius: 14,
                      showPlayOverlay: campaign.isVideo,
                    ),
                    const SizedBox(height: 12),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                campaign.title,
                                style: AppTextStyles.displayTitle(
                                  fontSize: 17.5,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                campaign.advertiser,
                                style: AppTextStyles.caption(
                                  color: const Color(0xFFE66A2B),
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 10),
                              FittedBox(
                                fit: BoxFit.scaleDown,
                                alignment: Alignment.centerLeft,
                                child: Row(
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 12,
                                        vertical: 4,
                                      ),
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFD7F2EA),
                                        borderRadius: BorderRadius.circular(14),
                                      ),
                                      child: Text(
                                        campaign.category,
                                        style: AppTextStyles.caption(
                                          color: AppColors.tealDark,
                                          fontSize: 11.5,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ),
                                    Container(
                                      width: 1,
                                      height: 14,
                                      margin: const EdgeInsets.symmetric(
                                        horizontal: 10,
                                      ),
                                      color: AppColors.inputBorder,
                                    ),
                                    Image.asset(
                                      AppAssets.iconEye,
                                      width: 17,
                                      height: 13,
                                      fit: BoxFit.contain,
                                    ),
                                    const SizedBox(width: 5),
                                    Text(
                                      '${campaign.minViews} Views',
                                      style: AppTextStyles.caption(
                                        color: AppColors.textPrimary,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 10),
                        RewardBadgeCard(rewardXaf: campaign.rewardXaf),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              // Segmented Toggle
              Obx(
                () => Container(
                  height: 44,
                  decoration: BoxDecoration(
                    color: const Color(0xFFEAF0F3),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: _SegmentButton(
                          label: 'campaign_details'.tr,
                          isSelected: controller.selectedSegment.value == 0,
                          onTap: () => controller.selectSegment(0),
                        ),
                      ),
                      Expanded(
                        child: _SegmentButton(
                          label: 'instructions'.tr,
                          isSelected: controller.selectedSegment.value == 1,
                          onTap: () => controller.selectSegment(1),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Obx(() {
                if (controller.selectedSegment.value == 1) {
                  return _InstructionsCard();
                }
                return Column(
                  children: [
                    _CampaignInfoCard(controller: controller),
                    const SizedBox(height: 12),
                    _AdvertisementContentCard(controller: controller),
                  ],
                );
              }),
              const SizedBox(height: 20),
              Obx(
                () => CustomButton.primary(
                  label: campaign.isFull
                      ? 'campaign_full'.tr
                      : 'request_to_advertise'.tr,
                  isLoading: controller.isSubmitting.value,
                  onPressed:
                      campaign.isFull ? null : controller.requestToAdvertise,
                ),
              ),
              const SizedBox(height: 12),
              CustomButton.outlined(
                label: 'cancel'.tr,
                onPressed: controller.goBack,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SegmentButton extends StatelessWidget {
  const _SegmentButton({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(24),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.tealDark : Colors.transparent,
          borderRadius: BorderRadius.circular(24),
        ),
        child: Center(
          child: Text(
            label,
            style: AppTextStyles.chipLabel(
              color: isSelected ? Colors.white : AppColors.textPrimary,
              fontSize: 13.5,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
    );
  }
}

class _CampaignInfoCard extends StatelessWidget {
  const _CampaignInfoCard({required this.controller});

  final CampaignDetailsController controller;

  @override
  Widget build(BuildContext context) {
    final c = controller.campaign;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surfaceWhite,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Campaign Information',
            style: AppTextStyles.fieldLabel(),
          ),
          const SizedBox(height: 12),
          _InfoRow(
            svgAsset: AppAssets.iconCampaignCode,
            label: 'Campaign Code',
            value: c.campaignCode,
          ),
          const SizedBox(height: 10),
          _InfoRow(
            svgAsset: AppAssets.iconSlots,
            label: 'Available Promoter Slots',
            value: '${c.availableSlots}/${c.totalSlots}',
          ),
          const SizedBox(height: 10),
          _InfoRow(
            svgAsset: AppAssets.iconCalendar,
            label: 'Placement Deadline',
            value: c.deadline,
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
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
        SvgPicture.asset(svgAsset, width: 16, height: 16),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.caption(
              color: AppColors.textPrimary,
              fontSize: 12.5,
              fontWeight: FontWeight.w500,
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

class _AdvertisementContentCard extends StatelessWidget {
  const _AdvertisementContentCard({required this.controller});

  final CampaignDetailsController controller;

  @override
  Widget build(BuildContext context) {
    final c = controller.campaign;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surfaceWhite,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Advertisement Content',
            style: AppTextStyles.fieldLabel(),
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFF1F4F7),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        c.caption,
                        style: AppTextStyles.caption(
                          color: AppColors.textSecondary,
                          fontSize: 11.5,
                        ).copyWith(height: 1.4),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        c.hashtags,
                        style: AppTextStyles.caption(
                          color: const Color(0xFF0284C7),
                          fontSize: 11.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () => controller.copyText(
                    '${c.caption}\n${c.hashtags}',
                    'Caption',
                  ),
                  icon: const Icon(
                    Icons.copy_rounded,
                    size: 19,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Text(
            'Tracking Link',
            style: AppTextStyles.fieldLabel(),
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xFFF1F4F7),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    c.trackingLink,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.caption(
                      color: AppColors.textSecondary,
                      fontSize: 12,
                    ),
                  ),
                ),
                IconButton(
                  onPressed: () => controller.copyText(
                    c.trackingLink,
                    'Tracking link',
                  ),
                  icon: const Icon(
                    Icons.link_rounded,
                    size: 20,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _InstructionsCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    const steps = [
      'Request and receive slot approval before posting to your WhatsApp Status.',
      'Share the approved campaign media with the exact caption and tracking link within 2 hours.',
      'Capture a clear screenshot or short continuous recording once views reach at least 100.',
      'Do not include viewer names or phone numbers; submit proof within 24 hours of posting.',
    ];

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceWhite,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Posting & Evidence Instructions',
            style: AppTextStyles.fieldLabel(),
          ),
          const SizedBox(height: 12),
          for (var i = 0; i < steps.length; i++) ...[
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${i + 1}. ',
                  style: AppTextStyles.caption(
                    color: AppColors.tealDark,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Expanded(
                  child: Text(
                    steps[i],
                    style: AppTextStyles.caption(
                      color: AppColors.textSecondary,
                      fontSize: 12.5,
                    ).copyWith(height: 1.45),
                  ),
                ),
              ],
            ),
            if (i < steps.length - 1) const SizedBox(height: 10),
          ],
        ],
      ),
    );
  }
}
