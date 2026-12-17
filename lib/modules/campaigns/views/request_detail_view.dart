import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import '../../../app/core/constants/app_assets.dart';
import '../../../app/core/constants/app_colors.dart';
import '../../../app/core/theme/app_text_styles.dart';
import '../../../app/custom_widgets/custom_widgets.dart';
import '../controllers/request_detail_controller.dart';
import '../models/campaign_model.dart';

class RequestDetailView extends GetView<RequestDetailController> {
  const RequestDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    final req = controller.request;
    final isApproved = req.status == PlacementRequestStatus.approved;
    final isRejected = req.status == PlacementRequestStatus.rejected;
    final isExpired = req.status == PlacementRequestStatus.expired;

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
                      'my_requests'.tr,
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
              // Campaign Summary Card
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
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CampaignArtworkCard(
                      artwork: req.artwork,
                      width: 74,
                      height: 78,
                      borderRadius: 12,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            req.campaignTitle,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyles.fieldLabel().copyWith(
                              fontSize: 13.5,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            req.advertiser,
                            style: AppTextStyles.caption(
                              color: const Color(0xFFE66A2B),
                              fontSize: 11.5,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 8),
                          FittedBox(
                            fit: BoxFit.scaleDown,
                            alignment: Alignment.centerLeft,
                            child: Row(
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
                                    req.category,
                                    style: AppTextStyles.caption(
                                      color: AppColors.tealDark,
                                      fontSize: 10.5,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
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
                                  '${req.minViews} Views',
                                  style: AppTextStyles.caption(
                                    color: AppColors.textPrimary,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    RewardBadgeCard(rewardXaf: req.rewardXaf),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              // Request Information Card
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
                      'Request Information',
                      style: AppTextStyles.fieldLabel(),
                    ),
                    const SizedBox(height: 12),
                    _RequestMetaRow(
                      svgAsset: AppAssets.iconCampaignCode,
                      label: 'Request ID',
                      value: req.requestId,
                    ),
                    const Divider(height: 18, color: AppColors.inputBorder),
                    _RequestMetaRow(
                      svgAsset: AppAssets.iconCalendar,
                      label: 'Submitted On',
                      value: req.deadlineRange,
                    ),
                    const Divider(height: 18, color: AppColors.inputBorder),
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
                              child: _RequestStatusPill(status: req.status),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              // Request Timeline Card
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
                      'Request Timeline',
                      style: AppTextStyles.fieldLabel(),
                    ),
                    const SizedBox(height: 14),
                    _TimelineStepRow(
                      node: _TimelineNode.completed(),
                      title: 'Request sent',
                      subtitle: '30 Oct 2026, 10:02 AM',
                      lineColor: const Color(0xFF12A33A),
                    ),
                    _TimelineStepRow(
                      node: (isApproved || isRejected || isExpired)
                          ? _TimelineNode.completed()
                          : _TimelineNode.awaiting(),
                      title: isApproved
                          ? 'Admin review (completed)'
                          : 'Admin review (in progress)',
                      subtitle: isApproved
                          ? 'Posting slot confirmed'
                          : 'Awaiting Posting Approval',
                      lineColor: isApproved
                          ? const Color(0xFF12A33A)
                          : const Color(0xFFCBD5E1),
                    ),
                    _TimelineStepRow(
                      node: isApproved
                          ? _TimelineNode.completed()
                          : _TimelineNode.inactiveCheck(),
                      title: 'Approved to post',
                      subtitle: 'Your posting countdown starts here.',
                      lineColor: const Color(0xFFCBD5E1),
                    ),
                    _TimelineStepRow(
                      node: isRejected
                          ? _TimelineNode.rejected()
                          : _TimelineNode.inactiveRejected(),
                      title: isExpired ? 'Expired' : 'Rejected',
                      subtitle: '30 Oct 2026, 10:02 AM',
                      isLast: true,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              CustomButton.primary(
                label: isApproved
                    ? 'proceed_to_share'.tr
                    : 'contact_support'.tr,
                onPressed: controller.onPrimaryAction,
              ),
              const SizedBox(height: 12),
              CustomButton.outlined(
                label: 'back_to_my_request'.tr,
                onPressed: controller.goBack,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RequestMetaRow extends StatelessWidget {
  const _RequestMetaRow({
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

class _RequestStatusPill extends StatelessWidget {
  const _RequestStatusPill({required this.status});

  final PlacementRequestStatus status;

  @override
  Widget build(BuildContext context) {
    final (String text, Color bg, Color fg, Widget icon) = switch (status) {
      PlacementRequestStatus.awaitingApproval => (
          'Awaiting Posting Approval',
          const Color(0xFFFEF0B3),
          const Color(0xFF7D5200),
          SvgPicture.asset(AppAssets.statusAwaiting, width: 13, height: 13),
        ),
      PlacementRequestStatus.approved => (
          'Approved to Post',
          const Color(0xFFD1F5E0),
          const Color(0xFF15803D),
          Image.asset(AppAssets.statusApproved, width: 13, height: 13),
        ),
      PlacementRequestStatus.rejected => (
          'Request Rejected',
          const Color(0xFFFEE2E2),
          const Color(0xFFDC2626),
          SvgPicture.asset(AppAssets.statusRejected, width: 13, height: 13),
        ),
      PlacementRequestStatus.expired => (
          'Expired',
          const Color(0xFFE5E9F0),
          const Color(0xFF475569),
          SvgPicture.asset(AppAssets.statusExpired, width: 13, height: 13),
        ),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          icon,
          const SizedBox(width: 5),
          Text(
            text,
            style: AppTextStyles.caption(
              color: fg,
              fontSize: 10.5,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _TimelineNode extends StatelessWidget {
  const _TimelineNode({required this.child});

  final Widget child;

  factory _TimelineNode.completed() => _TimelineNode(
        child: Image.asset(
          AppAssets.statusApproved,
          width: 18,
          height: 18,
          fit: BoxFit.contain,
        ),
      );

  factory _TimelineNode.awaiting() => _TimelineNode(
        child: Container(
          width: 18,
          height: 18,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: Color(0xFFD97706),
          ),
          child: const Icon(
            Icons.access_time_rounded,
            size: 12,
            color: Colors.white,
          ),
        ),
      );

  factory _TimelineNode.inactiveCheck() => _TimelineNode(
        child: Container(
          width: 18,
          height: 18,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: Color(0xFFCBD5E1),
          ),
          child: const Icon(
            Icons.check_rounded,
            size: 12,
            color: Colors.white,
          ),
        ),
      );

  factory _TimelineNode.rejected() => _TimelineNode(
        child: SvgPicture.asset(
          AppAssets.statusRejected,
          width: 18,
          height: 18,
        ),
      );

  factory _TimelineNode.inactiveRejected() => _TimelineNode(
        child: Container(
          width: 18,
          height: 18,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: Color(0xFFCBD5E1),
          ),
          child: const Icon(
            Icons.close_rounded,
            size: 12,
            color: Colors.white,
          ),
        ),
      );

  @override
  Widget build(BuildContext context) => child;
}

class _TimelineStepRow extends StatelessWidget {
  const _TimelineStepRow({
    required this.node,
    required this.title,
    required this.subtitle,
    this.lineColor = const Color(0xFFCBD5E1),
    this.isLast = false,
  });

  final Widget node;
  final String title;
  final String subtitle;
  final Color lineColor;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 22,
            child: Column(
              children: [
                node,
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 1.8,
                      color: lineColor,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: isLast ? 2 : 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppTextStyles.fieldLabel().copyWith(fontSize: 13),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: AppTextStyles.caption(
                      color: AppColors.textSecondary,
                      fontSize: 11.5,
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
