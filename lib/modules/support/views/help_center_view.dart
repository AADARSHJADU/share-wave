import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import '../../../app/core/constants/app_assets.dart';
import '../../../app/core/constants/app_colors.dart';
import '../../../app/core/theme/app_text_styles.dart';
import '../controllers/help_center_controller.dart';

class HelpCenterView extends GetView<HelpCenterController> {
  const HelpCenterView({super.key});

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.paddingOf(context).top;

    return Scaffold(
      backgroundColor: const Color(0xFFF6FAFA),
      body: Column(
        children: [
          // Teal curved header with search bar
          Container(
            width: double.infinity,
            padding: EdgeInsets.fromLTRB(20, topPadding + 14, 20, 22),
            decoration: const BoxDecoration(
              color: Color(0xFF0E7E73),
              borderRadius: BorderRadius.vertical(
                bottom: Radius.circular(28),
              ),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    InkWell(
                      onTap: controller.goBack,
                      borderRadius: BorderRadius.circular(20),
                      child: Container(
                        width: 36,
                        height: 36,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white,
                        ),
                        child: const Icon(
                          Icons.chevron_left_rounded,
                          color: AppColors.tealDark,
                          size: 24,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Text(
                        'help_center'.tr,
                        textAlign: TextAlign.center,
                        style: AppTextStyles.displayTitle(
                          color: Colors.white,
                          fontSize: 19,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    const SizedBox(width: 36),
                  ],
                ),
                const SizedBox(height: 18),
                Container(
                  height: 46,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(26),
                  ),
                  child: TextField(
                    controller: controller.searchController,
                    onChanged: controller.onSearchChanged,
                    style: AppTextStyles.inputText(),
                    decoration: InputDecoration(
                      hintText: 'search_dots'.tr,
                      hintStyle: AppTextStyles.inputHint(fontSize: 13.5),
                      prefixIcon: const Icon(
                        Icons.search_rounded,
                        color: AppColors.textSecondary,
                        size: 22,
                      ),
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(vertical: 11),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(18, 18, 18, 24),
              child: Column(
                children: [
                  Obx(
                    () => Row(
                      children: [
                        Expanded(
                          child: _QuickHelpCard(
                            svgAsset: AppAssets.iconChatRed,
                            iconBg: const Color(0xFFFEEAEA),
                            label: 'chat_with_us'.tr,
                            isSelected: controller.selectedHelpTab.value == 0,
                            onTap: () => controller.selectHelpTab(0),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _QuickHelpCard(
                            svgAsset: AppAssets.iconMailBlue,
                            iconBg: const Color(0xFFEAF3FE),
                            label: 'email_label'.tr,
                            isSelected: controller.selectedHelpTab.value == 1,
                            onTap: () => controller.selectHelpTab(1),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _QuickHelpCard(
                            svgAsset: AppAssets.iconHelpAmber,
                            iconBg: const Color(0xFFFEF4E3),
                            label: 'faq_label'.tr,
                            isSelected: controller.selectedHelpTab.value == 2,
                            onTap: () => controller.selectHelpTab(2),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  // FAQ Accordion Card
                  Obx(() {
                    final faqs = controller.filteredFaqs;
                    return Container(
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
                        children: List.generate(faqs.length, (index) {
                          final faq = faqs[index];
                          final isExpanded =
                              controller.expandedFaqIndex.value == index;
                          return Column(
                            children: [
                              InkWell(
                                onTap: () => controller.toggleFaq(index),
                                borderRadius: BorderRadius.circular(14),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 15,
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Expanded(
                                            child: Text(
                                              faq.question,
                                              style: AppTextStyles.fieldLabel()
                                                  .copyWith(fontSize: 14.5),
                                            ),
                                          ),
                                          Icon(
                                            isExpanded
                                                ? Icons.keyboard_arrow_up_rounded
                                                : Icons
                                                    .keyboard_arrow_down_rounded,
                                            color: AppColors.textPrimary,
                                          ),
                                        ],
                                      ),
                                      if (isExpanded) ...[
                                        const SizedBox(height: 8),
                                        Text(
                                          faq.answer,
                                          style: AppTextStyles.caption(
                                            color: AppColors.textSecondary,
                                            fontSize: 12.5,
                                          ).copyWith(height: 1.45),
                                        ),
                                      ],
                                    ],
                                  ),
                                ),
                              ),
                              if (index < faqs.length - 1)
                                const Divider(
                                  height: 1,
                                  indent: 16,
                                  endIndent: 16,
                                  color: AppColors.inputBorder,
                                ),
                            ],
                          );
                        }),
                      ),
                    );
                  }),
                  const SizedBox(height: 44),
                  // Still need help? Create Ticket Banner
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 14,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF0A664C),
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF0A664C)
                              .withValues(alpha: 0.25),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: Colors.black.withValues(alpha: 0.22),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Center(
                            child: SvgPicture.asset(
                              AppAssets.iconTicket,
                              width: 22,
                              height: 22,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'still_need_help'.tr,
                                style: AppTextStyles.fieldLabel(
                                  color: Colors.white,
                                ).copyWith(fontSize: 14),
                              ),
                              Text(
                                'create_tickets_here'.tr,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: AppTextStyles.caption(
                                  color: Colors.white.withValues(alpha: 0.85),
                                  fontSize: 11,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        ElevatedButton(
                          onPressed: controller.openCreateTicket,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFF3B21A),
                            foregroundColor: AppColors.textPrimary,
                            elevation: 0,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 10,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(22),
                            ),
                          ),
                          child: Text(
                            'create_ticket'.tr,
                            style: AppTextStyles.buttonLabel(
                              color: AppColors.textPrimary,
                              fontSize: 12.5,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _QuickHelpCard extends StatelessWidget {
  const _QuickHelpCard({
    required this.svgAsset,
    required this.iconBg,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String svgAsset;
  final Color iconBg;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 14),
        decoration: BoxDecoration(
          color: AppColors.surfaceWhite,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? AppColors.tealAccent : Colors.transparent,
            width: 1.25,
          ),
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
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: iconBg,
                borderRadius: BorderRadius.circular(11),
              ),
              child: Center(
                child: SvgPicture.asset(svgAsset, width: 19, height: 19),
              ),
            ),
            const SizedBox(height: 8),
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                label,
                maxLines: 1,
                style: AppTextStyles.caption(
                  color: AppColors.textPrimary,
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
