import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../app/core/constants/app_assets.dart';
import '../../../../app/core/constants/app_colors.dart';
import '../../../../app/core/theme/app_text_styles.dart';
import '../../../../app/custom_widgets/custom_widgets.dart';
import '../../../campaigns/models/campaign_model.dart';
import '../../controllers/home_controller.dart';

/// Main Home Dashboard tab matching the provided Home UI design.
class HomeDashboardTab extends GetView<HomeController> {
  const HomeDashboardTab({super.key});

  @override
  Widget build(BuildContext context) {
    final recommended = CampaignModel.sampleCampaigns.first;

    return Container(
      color: const Color(0xFFF6FAFA),
      child: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _HomeCurvedHeader(controller: controller),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _DailyPlacementLimitCard(controller: controller),
                  const SizedBox(height: 20),
                  Text(
                    'my_advertising_activity'.tr,
                    style: AppTextStyles.displayTitle(
                      color: AppColors.textPrimary,
                      fontSize: 17,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Obx(
                    () => Row(
                      children: [
                        Expanded(
                          child: _ActivityStatCard(
                            count: controller.pendingRequestCount.value,
                            label: 'pending_request'.tr,
                            background: const Color(0xFFFBF1DA),
                            textColor: const Color(0xFF9C6500),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: _ActivityStatCard(
                            count: controller.approvedToPostCount.value,
                            label: 'approved_to_post_label'.tr,
                            background: const Color(0xFFDDF5FA),
                            textColor: const Color(0xFF0077B6),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: _ActivityStatCard(
                            count: controller.evidenceUnderReviewCount.value,
                            label: 'evidence_under_review'.tr,
                            background: const Color(0xFFFAEBDC),
                            textColor: const Color(0xFF9A4D16),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: _ActivityStatCard(
                            count: controller.approvedEarningCount.value,
                            label: 'approved_earning'.tr,
                            background: const Color(0xFFDFF7E6),
                            textColor: const Color(0xFF15803D),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 22),
                  _SectionHeader(
                    title: 'active_placement'.tr,
                    actionLabel: 'view_all'.tr,
                    onActionTap: controller.openActivePlacement,
                  ),
                  const SizedBox(height: 10),
                  _ActivePlacementCard(
                    onTap: controller.openActivePlacement,
                  ),
                  const SizedBox(height: 22),
                  _SectionHeader(
                    title: 'recommended_campaign'.tr,
                    actionLabel: 'view_all'.tr,
                    onActionTap: () => controller.switchTab(1),
                  ),
                  const SizedBox(height: 10),
                  _RecommendedCampaignCard(
                    campaign: recommended,
                    onRequestTap: () =>
                        controller.openCampaignDetails(recommended),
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

class _HomeCurvedHeader extends StatelessWidget {
  const _HomeCurvedHeader({required this.controller});

  final HomeController controller;

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.paddingOf(context).top;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        // Curved teal gradient backdrop
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          height: topPadding + 258,
          child: ClipPath(
            clipper: _HeaderBottomCurveClipper(),
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color(0xFF013638),
                    Color(0xFF045654),
                    Color(0xFF0B7E74),
                  ],
                ),
              ),
              child: CustomPaint(
                painter: _HeaderWaveSheenPainter(),
              ),
            ),
          ),
        ),
        // Foreground top bar + greeting + balance card
        Padding(
          padding: EdgeInsets.fromLTRB(16, topPadding + 10, 16, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    padding: const EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Image.asset(AppAssets.logoIcon, fit: BoxFit.contain),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    'ShareWave',
                    style: AppTextStyles.brandWordmark(
                      color: Colors.white,
                      fontSize: 22,
                    ),
                  ),
                  const Spacer(),
                  InkWell(
                    onTap: controller.onNotificationsTap,
                    borderRadius: BorderRadius.circular(20),
                    child: Padding(
                      padding: const EdgeInsets.all(6),
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          const Icon(
                            Icons.notifications_rounded,
                            color: Colors.white,
                            size: 25,
                          ),
                          Positioned(
                            top: 1,
                            right: 1,
                            child: Container(
                              width: 8,
                              height: 8,
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: AppColors.goldPrimary,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  InkWell(
                    onTap: () => controller.switchTab(4),
                    borderRadius: BorderRadius.circular(24),
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: const Color(0xFFFFD13B),
                        border: Border.all(
                          color: const Color(0xFF14A897),
                          width: 2,
                        ),
                      ),
                      child: const Center(
                        child: Icon(
                          Icons.person_rounded,
                          color: AppColors.tealDarkest,
                          size: 23,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              Obx(
                () => Text(
                  'hello_user'.trParams({'name': controller.promoterName}),
                  style: AppTextStyles.displayTitle(
                    color: const Color(0xFFF9C835),
                    fontSize: 25,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              const SizedBox(height: 2),
              Text(
                'ready_to_share_earn'.tr,
                style: AppTextStyles.bodySubtitle(
                  color: Colors.white.withValues(alpha: 0.92),
                  fontSize: 13.5,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 16),
              _BalanceSummaryCard(controller: controller),
            ],
          ),
        ),
      ],
    );
  }
}

class _HeaderBottomCurveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    return Path()
      ..lineTo(0, size.height - 32)
      ..quadraticBezierTo(
        size.width * 0.5,
        size.height + 10,
        size.width,
        size.height - 32,
      )
      ..lineTo(size.width, 0)
      ..close();
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}

class _HeaderWaveSheenPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final wave = Path()
      ..moveTo(w * 0.45, 0)
      ..cubicTo(w * 0.62, h * 0.36, w * 0.85, h * 0.28, w, h * 0.58)
      ..lineTo(w, 0)
      ..close();
    canvas.drawPath(
      wave,
      Paint()..color = const Color(0x1825D0B8),
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _BalanceSummaryCard extends StatelessWidget {
  const _BalanceSummaryCard({required this.controller});

  final HomeController controller;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF034E4F), Color(0xFF056864)],
        ),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.14),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.tealDarkest.withValues(alpha: 0.22),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Obx(
        () => IntrinsicHeight(
          child: Row(
            children: [
              Expanded(
                flex: 11,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'available_balance'.tr,
                      style: AppTextStyles.caption(
                        color: Colors.white.withValues(alpha: 0.88),
                        fontSize: 12.5,
                      ),
                    ),
                    const SizedBox(height: 6),
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        '${_formatXaf(controller.availableBalanceXaf.value)} XAF',
                        style: AppTextStyles.displayTitle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Material(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),
                      child: InkWell(
                        onTap: controller.onWithdrawTap,
                        borderRadius: BorderRadius.circular(24),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 9,
                          ),
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  'withdraw'.tr,
                                  style: AppTextStyles.buttonLabel(
                                    color: AppColors.tealDark,
                                    fontSize: 13.5,
                                  ),
                                ),
                                const SizedBox(width: 6),
                                const Icon(
                                  Icons.arrow_forward_rounded,
                                  size: 16,
                                  color: AppColors.tealDark,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                width: 1,
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                color: Colors.white.withValues(alpha: 0.22),
              ),
              Expanded(
                flex: 12,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _BalanceMiniRow(
                      icon: Icons.monetization_on_rounded,
                      iconBg: const Color(0xFFA7F3D0),
                      iconColor: const Color(0xFF047857),
                      label: 'lifetime_earnings'.tr,
                      labelColor: Colors.white.withValues(alpha: 0.85),
                      value:
                          '${_formatXaf(controller.lifetimeEarningsXaf.value)} XAF',
                    ),
                    Divider(
                      height: 10,
                      thickness: 0.7,
                      color: Colors.white.withValues(alpha: 0.16),
                    ),
                    _BalanceMiniRow(
                      icon: Icons.hourglass_bottom_rounded,
                      iconBg: const Color(0xFFD9F99D),
                      iconColor: const Color(0xFFB45309),
                      label: 'pending_rewards'.tr,
                      labelColor: const Color(0xFFF9C835),
                      value:
                          '${_formatXaf(controller.pendingRewardsXaf.value)} XAF',
                    ),
                    Divider(
                      height: 10,
                      thickness: 0.7,
                      color: Colors.white.withValues(alpha: 0.16),
                    ),
                    _BalanceMiniRow(
                      icon: Icons.account_balance_wallet_rounded,
                      iconBg: const Color(0xFF99F6E4),
                      iconColor: const Color(0xFF0F766E),
                      label: 'total_withdrawals'.tr,
                      labelColor: Colors.white.withValues(alpha: 0.85),
                      value:
                          '${_formatXaf(controller.totalWithdrawalsXaf.value)} XAF',
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BalanceMiniRow extends StatelessWidget {
  const _BalanceMiniRow({
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.label,
    required this.labelColor,
    required this.value,
  });

  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  final String label;
  final Color labelColor;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 28,
          height: 28,
          decoration: BoxDecoration(
            color: iconBg,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, size: 17, color: iconColor),
        ),
        const SizedBox(width: 9),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.caption(
                  color: labelColor,
                  fontSize: 10.5,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                value,
                style: AppTextStyles.fieldLabel(color: Colors.white).copyWith(
                  fontSize: 13.5,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _DailyPlacementLimitCard extends StatelessWidget {
  const _DailyPlacementLimitCard({required this.controller});

  final HomeController controller;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surfaceWhite,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Obx(
        () => Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'todays_placement_limit'.tr,
                    style: AppTextStyles.fieldLabel(),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: List.generate(controller.dailyMaxLimit, (i) {
                      final isDone = i < controller.dailyCompleted.value;
                      return Expanded(
                        child: Container(
                          height: 10,
                          margin: EdgeInsets.only(
                            right: i < controller.dailyMaxLimit - 1 ? 6 : 0,
                          ),
                          decoration: BoxDecoration(
                            color: isDone
                                ? const Color(0xFF1BA347)
                                : const Color(0xFFDCE4EA),
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                      );
                    }),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'completed_of_max'.trParams({
                      'done': '${controller.dailyCompleted.value}',
                      'max': '${controller.dailyMaxLimit}',
                    }),
                    style: AppTextStyles.caption(
                      color: AppColors.textSecondary,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 14),
            Container(
              width: 72,
              padding: const EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(
                color: const Color(0xFF1BA347),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                children: [
                  Text(
                    '${controller.dailyRemaining}',
                    style: AppTextStyles.displayTitle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      height: 1.0,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    'remaining'.tr,
                    style: AppTextStyles.caption(
                      color: Colors.white,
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

class _ActivityStatCard extends StatelessWidget {
  const _ActivityStatCard({
    required this.count,
    required this.label,
    required this.background,
    required this.textColor,
  });

  final int count;
  final String label;
  final Color background;
  final Color textColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 84,
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 10),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            '$count',
            style: AppTextStyles.displayTitle(
              color: textColor,
              fontSize: 22,
              fontWeight: FontWeight.w800,
              height: 1.0,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            textAlign: TextAlign.center,
            maxLines: 2,
            style: AppTextStyles.caption(
              color: textColor,
              fontSize: 10.5,
              fontWeight: FontWeight.w600,
            ).copyWith(height: 1.15),
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
    required this.title,
    required this.actionLabel,
    required this.onActionTap,
  });

  final String title;
  final String actionLabel;
  final VoidCallback onActionTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.displayTitle(
              color: AppColors.textPrimary,
              fontSize: 17,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        const SizedBox(width: 8),
        InkWell(
          onTap: onActionTap,
          borderRadius: BorderRadius.circular(8),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
            child: Text(
              actionLabel,
              style: AppTextStyles.caption(
                color: AppColors.tealDark,
                fontSize: 13,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _ActivePlacementCard extends StatelessWidget {
  const _ActivePlacementCard({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.surfaceWhite,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFF1BA347), width: 1.25),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.03),
              blurRadius: 10,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: IntrinsicHeight(
          child: Row(
            children: [
              const CampaignArtworkCard(
                artwork: CampaignArtworkType.headphones,
                width: 58,
                height: 62,
                borderRadius: 12,
              ),
              const SizedBox(width: 10),
              Expanded(
                flex: 12,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'New Wireless Headphones',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.fieldLabel().copyWith(fontSize: 12.5),
                    ),
                    const SizedBox(height: 2),
                    RichText(
                      text: TextSpan(
                        style: AppTextStyles.caption(fontSize: 10.5),
                        children: const [
                          TextSpan(text: 'CLM-784321 • '),
                          TextSpan(
                            text: 'Electronics',
                            style: TextStyle(
                              color: Color(0xFF0284C7),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF1BA347),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'approved_to_post_btn'.tr,
                              style: AppTextStyles.caption(
                                color: Colors.white,
                                fontSize: 10.5,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(width: 4),
                            const Icon(
                              Icons.arrow_forward_rounded,
                              size: 12,
                              color: Colors.white,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                width: 1,
                margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                color: AppColors.inputBorder,
              ),
              Expanded(
                flex: 10,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _DeadlineMetaRow(
                      icon: Icons.timer_outlined,
                      iconBg: const Color(0xFF2B7A50),
                      title: 'post_by'.tr,
                      value: 'Today, 10:30 PM',
                      valueColor: const Color(0xFFD92D20),
                    ),
                    const SizedBox(height: 8),
                    _DeadlineMetaRow(
                      icon: Icons.event_available_outlined,
                      iconBg: const Color(0xFF6B8577),
                      title: 'submit_evidence_by'.tr,
                      value: 'Dec 15, 11:59 PM',
                      valueColor: AppColors.textPrimary,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DeadlineMetaRow extends StatelessWidget {
  const _DeadlineMetaRow({
    required this.icon,
    required this.iconBg,
    required this.title,
    required this.value,
    required this.valueColor,
  });

  final IconData icon;
  final Color iconBg;
  final String title;
  final String value;
  final Color valueColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 24,
          height: 24,
          decoration: BoxDecoration(
            color: iconBg,
            borderRadius: BorderRadius.circular(7),
          ),
          child: Icon(icon, size: 14, color: Colors.white),
        ),
        const SizedBox(width: 6),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.caption(
                  color: AppColors.textSecondary,
                  fontSize: 9.5,
                ),
              ),
              Text(
                value,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.caption(
                  color: valueColor,
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _RecommendedCampaignCard extends StatelessWidget {
  const _RecommendedCampaignCard({
    required this.campaign,
    required this.onRequestTap,
  });

  final CampaignModel campaign;
  final VoidCallback onRequestTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surfaceWhite,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.045),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          Positioned(
            top: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
              decoration: const BoxDecoration(
                color: Color(0xFFE59D0C),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(12),
                ),
              ),
              child: Text(
                campaign.category,
                style: AppTextStyles.caption(
                  color: Colors.white,
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 14, 12, 12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CampaignArtworkCard(
                  artwork: campaign.artwork,
                  width: 82,
                  height: 82,
                  borderRadius: 12,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 10),
                      Text(
                        campaign.title,
                        style: AppTextStyles.fieldLabel().copyWith(
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        campaign.advertiser,
                        style: AppTextStyles.caption(
                          color: const Color(0xFFE66A2B),
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 8),
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerLeft,
                        child: Row(
                          children: [
                            Image.asset(
                              AppAssets.iconCoinStack,
                              width: 16,
                              height: 16,
                              fit: BoxFit.contain,
                            ),
                            const SizedBox(width: 5),
                            Text(
                              '${campaign.rewardXaf} XAF',
                              style: AppTextStyles.fieldLabel(
                                color: AppColors.tealDark,
                              ).copyWith(fontSize: 13.5),
                            ),
                            Container(
                              width: 1,
                              height: 14,
                              margin: const EdgeInsets.symmetric(horizontal: 10),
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
                              'min_views_prefix'.trParams({
                                'count': '${campaign.minViews}',
                              }),
                              style: AppTextStyles.caption(
                                color: AppColors.textPrimary,
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 10),
                      Align(
                        alignment: Alignment.centerRight,
                        child: Material(
                          borderRadius: BorderRadius.circular(24),
                          clipBehavior: Clip.antiAlias,
                          child: InkWell(
                            onTap: onRequestTap,
                            child: Ink(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 8,
                              ),
                              decoration: BoxDecoration(
                                gradient: AppColors.primaryButtonGradient,
                                borderRadius: BorderRadius.circular(24),
                              ),
                              child: FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      'request_to_advertise'.tr,
                                      style: AppTextStyles.buttonLabel(
                                        fontSize: 12,
                                      ),
                                    ),
                                    const SizedBox(width: 6),
                                    const Icon(
                                      Icons.arrow_forward_rounded,
                                      size: 14,
                                      color: Colors.white,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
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
    );
  }
}

String _formatXaf(int amount) {
  final str = amount.toString();
  if (str.length <= 3) return str;
  final buf = StringBuffer();
  for (var i = 0; i < str.length; i++) {
    final posFromRight = str.length - i;
    if (i > 0 && posFromRight % 3 == 0) {
      buf.write(',');
    }
    buf.write(str[i]);
  }
  return buf.toString();
}
