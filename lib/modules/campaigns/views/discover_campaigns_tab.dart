import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app/core/constants/app_assets.dart';
import '../../../app/core/constants/app_colors.dart';
import '../../../app/core/theme/app_text_styles.dart';
import '../../../app/custom_widgets/custom_widgets.dart';
import '../../home/controllers/home_controller.dart';
import '../models/campaign_model.dart';

/// Discover Campaigns tab matching the provided Campaigns list design.
class DiscoverCampaignsTab extends GetView<HomeController> {
  const DiscoverCampaignsTab({super.key});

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
              'discover_campaigns'.tr,
              style: AppTextStyles.displayTitle(
                color: AppColors.textPrimary,
                fontSize: 19,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 14),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                height: 46,
                decoration: BoxDecoration(
                  color: AppColors.surfaceWhite,
                  borderRadius: BorderRadius.circular(26),
                  border: Border.all(
                    color: const Color(0xFFB5DDD6),
                    width: 1.1,
                  ),
                ),
                child: TextField(
                  controller: controller.searchController,
                  onChanged: controller.onSearchChanged,
                  textAlignVertical: TextAlignVertical.center,
                  style: AppTextStyles.inputText(),
                  decoration: InputDecoration(
                    hintText: 'search_campaigns'.tr,
                    hintStyle: AppTextStyles.inputHint(fontSize: 13.5),

                    prefixIcon: const Icon(
                      Icons.search_rounded,
                      color: AppColors.textSecondary,
                      size: 22,
                    ),

                    prefixIconConstraints: const BoxConstraints(
                      minWidth: 48,
                      minHeight: 46,
                    ),

                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,

                    isDense: true,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 0,
                      vertical: 0,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 14),
            SizedBox(
              height: 36,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: HomeController.campaignCategories.length,
                separatorBuilder: (_, _) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final cat = HomeController.campaignCategories[index];
                  return Obx(() {
                    final isSelected =
                        controller.selectedCategory.value == cat;
                    return InkWell(
                      onTap: () => controller.selectCategory(cat),
                      borderRadius: BorderRadius.circular(20),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 160),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? AppColors.tealDark
                              : AppColors.surfaceWhite,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: isSelected
                                ? AppColors.tealDark
                                : AppColors.tealAccent,
                            width: 1.0,
                          ),
                        ),
                        child: Text(
                          cat,
                          style: AppTextStyles.chipLabel(
                            color: isSelected
                                ? Colors.white
                                : AppColors.textPrimary,
                            fontSize: 12.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    );
                  });
                },
              ),
            ),
            const SizedBox(height: 12),
            Obx(
              () => Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: _StatusTabItem(
                        label: 'Available (12)',
                        isSelected: controller.selectedCampaignTab.value ==
                            CampaignStatusTab.available,
                        onTap: () => controller
                            .selectCampaignTab(CampaignStatusTab.available),
                      ),
                    ),
                    Flexible(
                      child: _StatusTabItem(
                        label:
                            'My Request(${controller.placementRequests.length > 4 ? controller.placementRequests.length - 3 : 1})',
                        isSelected: controller.selectedCampaignTab.value ==
                            CampaignStatusTab.myRequest,
                        onTap: () => controller
                            .selectCampaignTab(CampaignStatusTab.myRequest),
                      ),
                    ),
                    Flexible(
                      child: _StatusTabItem(
                        label: 'Approved (1)',
                        isSelected: controller.selectedCampaignTab.value ==
                            CampaignStatusTab.approved,
                        onTap: () => controller
                            .selectCampaignTab(CampaignStatusTab.approved),
                      ),
                    ),
                    Flexible(
                      child: _StatusTabItem(
                        label: 'Completed',
                        isSelected: controller.selectedCampaignTab.value ==
                            CampaignStatusTab.completed,
                        onTap: () => controller
                            .selectCampaignTab(CampaignStatusTab.completed),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const Divider(height: 1, color: AppColors.inputBorder),
            Expanded(
              child: Obx(() {
                final items = controller.filteredCampaigns;
                if (items.isEmpty) {
                  return Center(
                    child: Text(
                      'no_matching_campaigns'.tr,
                      style: AppTextStyles.bodySubtitle(),
                    ),
                  );
                }
                return ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 14, 16, 20),
                  itemCount: items.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final campaign = items[index];
                    return _DiscoverCampaignCard(
                      campaign: campaign,
                      onTap: () => controller.openCampaignDetails(campaign),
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

class _StatusTabItem extends StatelessWidget {
  const _StatusTabItem({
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
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                label,
                maxLines: 1,
                style: AppTextStyles.caption(
                  color: isSelected
                      ? AppColors.textPrimary
                      : AppColors.textSecondary,
                  fontSize: 12,
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w600,
                ),
              ),
            ),
          ),
          AnimatedContainer(
            duration: const Duration(milliseconds: 160),
            height: 2.5,
            width: isSelected ? 74 : 0,
            decoration: BoxDecoration(
              color: AppColors.tealDark,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        ],
      ),
    );
  }
}

class _DiscoverCampaignCard extends StatelessWidget {
  const _DiscoverCampaignCard({
    required this.campaign,
    required this.onTap,
  });

  final CampaignModel campaign;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(11),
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
        child: Row(
          children: [
            CampaignArtworkCard(
              artwork: campaign.artwork,
              width: 78,
              height: 82,
              borderRadius: 12,
              showPlayOverlay: campaign.isVideo,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    campaign.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.fieldLabel().copyWith(fontSize: 13.5),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    campaign.advertiser,
                    style: AppTextStyles.caption(
                      color: const Color(0xFFE66A2B),
                      fontSize: 11.5,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 5),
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
                      campaign.category,
                      style: AppTextStyles.caption(
                        color: AppColors.tealDark,
                        fontSize: 10.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          alignment: Alignment.centerLeft,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Image.asset(
                                AppAssets.iconCoinStack,
                                width: 14,
                                height: 14,
                                fit: BoxFit.contain,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                '${campaign.rewardXaf} XAF',
                                style: AppTextStyles.caption(
                                  color: AppColors.textPrimary,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Image.asset(
                                AppAssets.iconEye,
                                width: 15,
                                height: 12,
                                fit: BoxFit.contain,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                '${campaign.minViews} Views',
                                style: AppTextStyles.caption(
                                  color: AppColors.textPrimary,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 6),
                      Flexible(
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: campaign.isFull
                              ? Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 6,
                                  ),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFB5BAC1),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      const Icon(
                                        Icons.groups_rounded,
                                        size: 12,
                                        color: Colors.white,
                                      ),
                                      const SizedBox(width: 4),
                                      Text(
                                        'campaign_full'.tr,
                                        style: AppTextStyles.caption(
                                          color: Colors.white,
                                          fontSize: 10,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              : Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 6,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppColors.tealDark,
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        'request_to_advertise'.tr,
                                        style: AppTextStyles.caption(
                                          color: Colors.white,
                                          fontSize: 9.5,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                      const SizedBox(width: 3),
                                      const Icon(
                                        Icons.arrow_forward_rounded,
                                        size: 11,
                                        color: Colors.white,
                                      ),
                                    ],
                                  ),
                                ),
                        ),
                      ),
                    ],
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
