import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app/core/constants/app_colors.dart';
import '../../../app/core/localization/language_controller.dart';
import '../../../app/core/theme/app_text_styles.dart';
import '../../../app/routes/app_routes.dart';
import '../../campaigns/models/campaign_model.dart';
import '../../profile_setup/models/interest_category_model.dart';
import '../../profile_setup/models/policy_document_model.dart';

enum CampaignStatusTab {
  available,
  myRequest,
  approved,
  completed,
}

enum PlacementFilterChip {
  all,
  pending,
  approved,
  rejected,
}

class HomeController extends GetxController {
  final RxInt currentTabIndex = 0.obs;

  // Promoter profile & summary stats
  final RxString promoterFullName = 'Sarah Mbeki'.obs;
  final RxString promoterPhone = '+237 6XX XXX XXXX'.obs;
  final RxString promoterCountry = 'Cameroon'.obs;
  final RxString promoterCity = 'Douala'.obs;

  String get promoterName {
    final trimmed = promoterFullName.value.trim();
    if (trimmed.isEmpty) return 'Sarah';
    return trimmed.split(RegExp(r'\s+')).first;
  }

  final RxInt availableBalanceXaf = 1500.obs;
  final RxInt lifetimeEarningsXaf = 3000.obs;
  final RxInt pendingRewardsXaf = 450.obs;
  final RxInt totalWithdrawalsXaf = 1500.obs;
  final RxInt dailyCompleted = 2.obs;
  final int dailyMaxLimit = 4;

  // Activity counters
  final RxInt pendingRequestCount = 1.obs;
  final RxInt approvedToPostCount = 1.obs;
  final RxInt evidenceUnderReviewCount = 2.obs;
  final RxInt approvedEarningCount = 1.obs;

  // Profile interests stored as translation keys so they update with locale
  final RxList<String> myInterests = <String>[
    'cat_fashion',
    'cat_events',
    'cat_food',
  ].obs;

  final RxBool campaignAlertsEnabled = true.obs;
  final RxBool placementUpdatesEnabled = false.obs;
  final RxBool earningsPaymentsEnabled = false.obs;

  // Campaigns state
  final RxList<CampaignModel> campaigns =
      <CampaignModel>[...CampaignModel.sampleCampaigns].obs;
  final TextEditingController searchController = TextEditingController();
  final RxString searchQuery = ''.obs;
  final RxString selectedCategory = 'All Campaign'.obs;
  final Rx<CampaignStatusTab> selectedCampaignTab =
      CampaignStatusTab.available.obs;

  // Placements / My Requests state
  final RxList<PlacementRequestModel> placementRequests =
      <PlacementRequestModel>[...PlacementRequestModel.sampleRequests].obs;
  final Rx<PlacementFilterChip> selectedRequestFilter =
      PlacementFilterChip.all.obs;

  static const List<String> campaignCategories = [
    'All Campaign',
    'Technology',
    'Food',
    'Travel',
    'Fashion',
  ];

  int get dailyRemaining =>
      (dailyMaxLimit - dailyCompleted.value).clamp(0, dailyMaxLimit);

  List<CampaignModel> get filteredCampaigns {
    final query = searchQuery.value.trim().toLowerCase();
    final cat = selectedCategory.value;

    return campaigns.where((c) {
      final matchesSearch = query.isEmpty ||
          c.title.toLowerCase().contains(query) ||
          c.advertiser.toLowerCase().contains(query) ||
          c.category.toLowerCase().contains(query);

      final matchesCategory = cat == 'All Campaign' ||
          c.category.toLowerCase().contains(cat.toLowerCase());

      return matchesSearch && matchesCategory;
    }).toList();
  }

  List<PlacementRequestModel> get filteredRequests {
    switch (selectedRequestFilter.value) {
      case PlacementFilterChip.all:
        return placementRequests;
      case PlacementFilterChip.pending:
        return placementRequests
            .where((r) => r.status == PlacementRequestStatus.awaitingApproval)
            .toList();
      case PlacementFilterChip.approved:
        return placementRequests
            .where((r) => r.status == PlacementRequestStatus.approved)
            .toList();
      case PlacementFilterChip.rejected:
        return placementRequests
            .where((r) => r.status == PlacementRequestStatus.rejected)
            .toList();
    }
  }

  int countRequestsByStatus(PlacementRequestStatus status) {
    return placementRequests.where((r) => r.status == status).length;
  }

  void switchTab(int index) {
    currentTabIndex.value = index;
  }

  void onSearchChanged(String value) {
    searchQuery.value = value;
  }

  void selectCategory(String category) {
    selectedCategory.value = category;
  }

  void selectCampaignTab(CampaignStatusTab tab) {
    selectedCampaignTab.value = tab;
  }

  void selectRequestFilter(PlacementFilterChip filter) {
    selectedRequestFilter.value = filter;
  }

  void openCampaignDetails(CampaignModel campaign) {
    Get.toNamed(AppRoutes.campaignDetails, arguments: campaign);
  }

  void openPlacementRequest(PlacementRequestModel request) {
    if (request.status == PlacementRequestStatus.approved) {
      Get.toNamed(AppRoutes.approvedToPost, arguments: request);
      return;
    }
    Get.toNamed(AppRoutes.requestDetail, arguments: request);
  }

  void openActivePlacement() {
    final approved = placementRequests.firstWhereOrNull(
      (r) => r.status == PlacementRequestStatus.approved,
    );
    Get.toNamed(
      AppRoutes.approvedToPost,
      arguments: approved ?? PlacementRequestModel.sampleRequests[1],
    );
  }

  void markRequestDeclaredPosted(PlacementRequestModel request) {
    final idx = placementRequests.indexOf(request);
    if (idx != -1) {
      placementRequests[idx] = request.copyWith(isDeclaredPosted: true);
    }
    if (dailyCompleted.value < dailyMaxLimit) {
      dailyCompleted.value++;
    }
  }

  PlacementRequestModel submitPlacementRequest(CampaignModel campaign) {
    final newReq = PlacementRequestModel(
      requestId: 'REQ-${784321 + placementRequests.length}',
      campaignTitle: campaign.title,
      advertiser: campaign.advertiser,
      category: campaign.category,
      rewardXaf: campaign.rewardXaf,
      minViews: campaign.minViews,
      submittedAt: 'Dec 17, 2026  03:15 PM',
      status: PlacementRequestStatus.awaitingApproval,
      artwork: campaign.artwork,
    );
    placementRequests.insert(0, newReq);
    pendingRequestCount.value++;
    return newReq;
  }

  // --- Profile & Settings Actions ---

  void removeInterest(String interest) {
    if (myInterests.length <= 1) {
      Get.snackbar(
        'Minimum Category',
        'At least 1 active interest category is required.',
        snackPosition: SnackPosition.TOP,
        backgroundColor: AppColors.textPrimary,
        colorText: Colors.white,
        margin: const EdgeInsets.all(16),
        borderRadius: 12,
      );
      return;
    }
    myInterests.remove(interest);
  }

  void openEditInterestsSheet() {
    final allCategories = InterestCategoryModel.defaultCategories;
    Get.bottomSheet(
      Container(
        decoration: const BoxDecoration(
          color: AppColors.surfaceWhite,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        padding: const EdgeInsets.fromLTRB(20, 14, 20, 26),
        child: SafeArea(
          top: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppColors.progressTrack,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'edit_interests'.tr,
                style: AppTextStyles.displayTitle(fontSize: 19),
              ),
              const SizedBox(height: 6),
              Text(
                'edit_interests_sub'.tr,
                style: AppTextStyles.bodySubtitle(fontSize: 13),
              ),
              const SizedBox(height: 14),
              Obx(
                () => Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: allCategories.map((cat) {
                    final selected = myInterests.contains(cat.titleKey);
                    return FilterChip(
                      selected: selected,
                      label: Text(cat.titleKey.tr),
                      selectedColor: AppColors.tealDark,
                      checkmarkColor: Colors.white,
                      labelStyle: AppTextStyles.chipLabel(
                        color: selected ? Colors.white : AppColors.textPrimary,
                        fontSize: 12,
                      ),
                      onSelected: (val) {
                        if (val) {
                          if (myInterests.length < 5) {
                            myInterests.add(cat.titleKey);
                          }
                        } else {
                          removeInterest(cat.titleKey);
                        }
                      },
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void openEditProfile() {
    Get.toNamed(AppRoutes.editProfile);
  }

  void openNotificationSettings() {
    Get.toNamed(AppRoutes.notificationSettings);
  }

  void openHelpCenter() {
    Get.toNamed(AppRoutes.helpCenter);
  }

  void openPrivacySecurity() {
    Get.toNamed(AppRoutes.policyDetail, arguments: PolicyDocumentType.privacy);
  }

  void openPaymentDetails() {
    Get.snackbar(
      'Payout Destination',
      'Verified MTN MoMo / Orange Money payout setup is linked to ${promoterPhone.value}.',
      snackPosition: SnackPosition.TOP,
      backgroundColor: AppColors.tealDark,
      colorText: Colors.white,
      margin: const EdgeInsets.all(16),
      borderRadius: 12,
    );
  }

  void openLanguagePicker() {
    final langController = Get.find<LanguageController>();
    Get.bottomSheet(
      Container(
        decoration: const BoxDecoration(
          color: AppColors.surfaceWhite,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),
        child: SafeArea(
          top: false,
          child: Obx(
            () => Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: AppColors.progressTrack,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'language'.tr,
                  style: AppTextStyles.displayTitle(fontSize: 19),
                ),
                const SizedBox(height: 10),
                for (final lang in AppLanguage.values)
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(
                      lang.translationKey.tr,
                      style: AppTextStyles.inputText(),
                    ),
                    trailing: langController.currentLanguage.value == lang
                        ? const Icon(
                            Icons.check_circle_rounded,
                            color: AppColors.tealAccent,
                          )
                        : null,
                    onTap: () {
                      Get.back();
                      langController.setLanguage(lang);
                    },
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void toggleCampaignAlerts() => campaignAlertsEnabled.toggle();
  void togglePlacementUpdates() => placementUpdatesEnabled.toggle();
  void toggleEarningsPayments() => earningsPaymentsEnabled.toggle();

  void openLogoutBottomSheet() {
    Get.bottomSheet(
      Container(
        decoration: const BoxDecoration(
          color: AppColors.surfaceWhite,
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
        padding: const EdgeInsets.fromLTRB(24, 26, 24, 30),
        child: SafeArea(
          top: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'logout_title'.tr,
                style: AppTextStyles.displayTitle(
                  color: AppColors.textPrimary,
                  fontSize: 21,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'logout_confirm_msg'.tr,
                textAlign: TextAlign.center,
                style: AppTextStyles.bodySubtitle(fontSize: 14.5),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () => Get.back(),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFF1F5F9),
                        foregroundColor: AppColors.textPrimary,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(26),
                        ),
                      ),
                      child: Text(
                        'cancel'.tr,
                        style: AppTextStyles.buttonLabel(
                          color: AppColors.textPrimary,
                          fontSize: 14.5,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: AppColors.primaryButtonGradient,
                        borderRadius: BorderRadius.circular(26),
                      ),
                      child: ElevatedButton(
                        onPressed: backToWelcome,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.transparent,
                          shadowColor: Colors.transparent,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(26),
                          ),
                        ),
                        child: Text(
                          'yes_logout'.tr,
                          style: AppTextStyles.buttonLabel(
                            color: Colors.white,
                            fontSize: 14.5,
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
      ),
      barrierColor: Colors.black.withValues(alpha: 0.55),
    );
  }

  void onWithdrawTap() {
    Get.snackbar(
      'Withdrawal',
      'Minimum withdrawal is 1,000 XAF. Your 1,500 XAF balance is eligible.',
      snackPosition: SnackPosition.TOP,
      backgroundColor: AppColors.tealDark,
      colorText: Colors.white,
      margin: const EdgeInsets.all(16),
      borderRadius: 12,
    );
  }

  void onNotificationsTap() {
    Get.snackbar(
      'Notifications',
      '1 new campaign matches your selected categories.',
      snackPosition: SnackPosition.TOP,
      backgroundColor: AppColors.tealDark,
      colorText: Colors.white,
      margin: const EdgeInsets.all(16),
      borderRadius: 12,
    );
  }

  void backToWelcome() {
    Get.offAllNamed(AppRoutes.welcome);
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}
