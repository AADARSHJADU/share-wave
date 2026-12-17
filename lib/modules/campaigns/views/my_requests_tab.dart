import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import '../../../app/core/constants/app_assets.dart';
import '../../../app/core/constants/app_colors.dart';
import '../../../app/core/theme/app_text_styles.dart';
import '../../../app/custom_widgets/custom_widgets.dart';
import '../../home/controllers/home_controller.dart';
import '../models/campaign_model.dart';

/// My Requests / Placements tab matching the provided My Requests UI design.
class MyRequestsTab extends GetView<HomeController> {
  const MyRequestsTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFF6FAFA),
      child: SafeArea(
        bottom: false,
        child: Column(
          children: [
            const SizedBox(height: 12),
            Text(
              'my_requests'.tr,
              style: AppTextStyles.displayTitle(
                color: AppColors.textPrimary,
                fontSize: 19,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 14),
            SizedBox(
              height: 36,
              child: Obx(
                () => ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  children: [
                    _FilterChipPill(
                      label: 'All (${controller.placementRequests.length})',
                      isSelected: controller.selectedRequestFilter.value ==
                          PlacementFilterChip.all,
                      onTap: () => controller
                          .selectRequestFilter(PlacementFilterChip.all),
                    ),
                    const SizedBox(width: 8),
                    _FilterChipPill(
                      label:
                          'Pending (${controller.countRequestsByStatus(PlacementRequestStatus.awaitingApproval)})',
                      isSelected: controller.selectedRequestFilter.value ==
                          PlacementFilterChip.pending,
                      onTap: () => controller
                          .selectRequestFilter(PlacementFilterChip.pending),
                    ),
                    const SizedBox(width: 8),
                    _FilterChipPill(
                      label:
                          'Approved(${controller.countRequestsByStatus(PlacementRequestStatus.approved)})',
                      isSelected: controller.selectedRequestFilter.value ==
                          PlacementFilterChip.approved,
                      onTap: () => controller
                          .selectRequestFilter(PlacementFilterChip.approved),
                    ),
                    const SizedBox(width: 8),
                    _FilterChipPill(
                      label:
                          'Rejected(${controller.countRequestsByStatus(PlacementRequestStatus.rejected)})',
                      isSelected: controller.selectedRequestFilter.value ==
                          PlacementFilterChip.rejected,
                      onTap: () => controller
                          .selectRequestFilter(PlacementFilterChip.rejected),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 14),
            Expanded(
              child: Obx(() {
                final items = controller.filteredRequests;
                if (items.isEmpty) {
                  return Center(
                    child: Text(
                      'No requests in this status.',
                      style: AppTextStyles.bodySubtitle(),
                    ),
                  );
                }
                return ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
                  itemCount: items.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final req = items[index];
                    return _PlacementRequestCard(
                      item: req,
                      onTap: () => controller.openPlacementRequest(req),
                    );
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}

class _FilterChipPill extends StatelessWidget {
  const _FilterChipPill({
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
      borderRadius: BorderRadius.circular(20),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.tealDark : AppColors.surfaceWhite,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? AppColors.tealDark : AppColors.tealAccent,
            width: 1.0,
          ),
        ),
        child: Text(
          label,
          style: AppTextStyles.chipLabel(
            color: isSelected ? Colors.white : AppColors.textPrimary,
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

class _PlacementRequestCard extends StatelessWidget {
  const _PlacementRequestCard({
    required this.item,
    required this.onTap,
  });

  final PlacementRequestModel item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.fromLTRB(12, 12, 12, 10),
        decoration: BoxDecoration(
          color: AppColors.surfaceWhite,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 10,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CampaignArtworkCard(
                  artwork: item.artwork,
                  width: 68,
                  height: 70,
                  borderRadius: 12,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.campaignTitle,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: AppTextStyles.fieldLabel().copyWith(
                                    fontSize: 13.5,
                                  ),
                                ),
                                const SizedBox(height: 1),
                                Text(
                                  item.advertiser,
                                  style: AppTextStyles.caption(
                                    color: const Color(0xFFE66A2B),
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 6),
                          _StatusBadge(status: item.status),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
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
                              item.category,
                              style: AppTextStyles.caption(
                                color: AppColors.tealDark,
                                fontSize: 10,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          const Spacer(),
                          const Icon(
                            Icons.chevron_right_rounded,
                            size: 20,
                            color: AppColors.textPrimary,
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerLeft,
                        child: Row(
                          children: [
                            Image.asset(
                              AppAssets.iconCoinStack,
                              width: 14,
                              height: 14,
                              fit: BoxFit.contain,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              '${item.rewardXaf} XAF',
                              style: AppTextStyles.fieldLabel(
                                color: AppColors.tealDark,
                              ).copyWith(fontSize: 12),
                            ),
                            Container(
                              width: 1,
                              height: 12,
                              margin:
                                  const EdgeInsets.symmetric(horizontal: 8),
                              color: AppColors.inputBorder,
                            ),
                            Image.asset(
                              AppAssets.iconEye,
                              width: 15,
                              height: 12,
                              fit: BoxFit.contain,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              '${item.minViews} Views Min.',
                              style: AppTextStyles.caption(
                                color: AppColors.textPrimary,
                                fontSize: 11.5,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            const Divider(height: 1, color: AppColors.inputBorder),
            const SizedBox(height: 8),
            FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Row(
                children: [
                  Text(
                    'Request ID: ',
                    style: AppTextStyles.caption(
                      color: AppColors.textSecondary,
                      fontSize: 10.5,
                    ),
                  ),
                  Text(
                    item.requestId,
                    style: AppTextStyles.caption(
                      color: AppColors.textPrimary,
                      fontSize: 10.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Container(
                    width: 1,
                    height: 11,
                    margin: const EdgeInsets.symmetric(horizontal: 10),
                    color: AppColors.inputBorder,
                  ),
                  Text(
                    'Submitted: ',
                    style: AppTextStyles.caption(
                      color: AppColors.textSecondary,
                      fontSize: 10.5,
                    ),
                  ),
                  Text(
                    item.submittedAt,
                    maxLines: 1,
                    style: AppTextStyles.caption(
                      color: AppColors.textPrimary,
                      fontSize: 10.5,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  const _StatusBadge({required this.status});

  final PlacementRequestStatus status;

  @override
  Widget build(BuildContext context) {
    final (String label, Color bg, Color fg, Widget icon) = switch (status) {
      PlacementRequestStatus.awaitingApproval => (
          'awaiting_approval'.tr,
          const Color(0xFFFEF0B3),
          const Color(0xFF8A5A00),
          SvgPicture.asset(AppAssets.statusAwaiting, width: 11, height: 11),
        ),
      PlacementRequestStatus.approved => (
          'approved_status'.tr,
          const Color(0xFFD1F5E0),
          const Color(0xFF15803D),
          Image.asset(AppAssets.statusApproved, width: 11, height: 11),
        ),
      PlacementRequestStatus.rejected => (
          'request_rejected'.tr,
          const Color(0xFFFEE2E2),
          const Color(0xFFDC2626),
          SvgPicture.asset(AppAssets.statusRejected, width: 11, height: 11),
        ),
      PlacementRequestStatus.expired => (
          'expired_status'.tr,
          const Color(0xFFE5E9F0),
          const Color(0xFF475569),
          SvgPicture.asset(AppAssets.statusExpired, width: 11, height: 11),
        ),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          icon,
          const SizedBox(width: 4),
          Text(
            label,
            style: AppTextStyles.caption(
              color: fg,
              fontSize: 9.5,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
