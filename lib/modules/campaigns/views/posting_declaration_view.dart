import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app/core/constants/app_assets.dart';
import '../../../app/core/constants/app_colors.dart';
import '../../../app/core/theme/app_text_styles.dart';
import '../../../app/custom_widgets/custom_widgets.dart';
import '../controllers/posting_declaration_controller.dart';

class PostingDeclarationView extends GetView<PostingDeclarationController> {
  const PostingDeclarationView({super.key});

  @override
  Widget build(BuildContext context) {
    final req = controller.request;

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
                      'posting_declaration'.tr,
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
              // Watermarked Hero Card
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
                    Stack(
                      children: [
                        CampaignArtworkCard(
                          artwork: req.artwork,
                          width: double.infinity,
                          height: 174,
                          borderRadius: 14,
                        ),
                        Positioned(
                          top: 0,
                          right: 0,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 6,
                            ),
                            decoration: const BoxDecoration(
                              color: Color(0xFFE8A608),
                              borderRadius: BorderRadius.only(
                                topRight: Radius.circular(14),
                                bottomLeft: Radius.circular(14),
                              ),
                            ),
                            child: Text(
                              req.claimReference,
                              style: AppTextStyles.caption(
                                color: AppColors.textPrimary,
                                fontSize: 11.5,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                        ),
                      ],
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
                                req.campaignTitle,
                                style: AppTextStyles.displayTitle(
                                  fontSize: 17.5,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                req.advertiser,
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
                                        req.category,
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
                                      '${req.minViews} Views',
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
                        RewardBadgeCard(rewardXaf: req.rewardXaf),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              // Caption & Unique Link Card
              Container(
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
                      'Caption',
                      style: AppTextStyles.caption(
                        color: AppColors.textSecondary,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF1F4F7),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  req.caption,
                                  style: AppTextStyles.caption(
                                    color: AppColors.textSecondary,
                                    fontSize: 11.5,
                                  ).copyWith(height: 1.4),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  req.hashtags,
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
                              '${req.caption}\n${req.hashtags}',
                              'Caption',
                            ),
                            icon: const Icon(
                              Icons.copy_rounded,
                              size: 19,
                              color: AppColors.tealAccent,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      'Your Unique link',
                      style: AppTextStyles.caption(
                        color: AppColors.textSecondary,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF1F4F7),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              req.trackingLink,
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
                              req.trackingLink,
                              'Unique link',
                            ),
                            icon: const Icon(
                              Icons.link_rounded,
                              size: 20,
                              color: AppColors.tealAccent,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              // Download & Share to WhatsApp Row
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: controller.onDownloadAsset,
                        icon: const Icon(
                          Icons.file_download_outlined,
                          size: 18,
                          color: AppColors.tealDark,
                        ),
                        label: Text(
                          'download'.tr,
                          style: AppTextStyles.buttonLabel(
                            color: AppColors.tealDark,
                            fontSize: 13,
                          ),
                        ),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          side: const BorderSide(
                            color: AppColors.tealDark,
                            width: 1.15,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(24),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: controller.onShareToWhatsApp,
                        icon: const Icon(
                          Icons.chat_bubble_outline_rounded,
                          size: 17,
                          color: Colors.white,
                        ),
                        label: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(
                            'share_to_whatsapp'.tr,
                            style: AppTextStyles.buttonLabel(
                              color: Colors.white,
                              fontSize: 13,
                            ),
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.tealDark,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 12,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(24),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 36),
              CustomButton.primary(
                label: 'i_have_posted'.tr,
                onPressed: controller.showDeclarationDialog,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
