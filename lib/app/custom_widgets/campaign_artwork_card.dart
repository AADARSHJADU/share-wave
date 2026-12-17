import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../modules/campaigns/models/campaign_model.dart';
import '../core/constants/app_assets.dart';
import '../core/constants/app_colors.dart';
import '../core/theme/app_text_styles.dart';

/// Crisp stylized product preview artwork matching the campaign cards and detail hero.
class CampaignArtworkCard extends StatelessWidget {
  const CampaignArtworkCard({
    super.key,
    required this.artwork,
    this.width = 78,
    this.height = 78,
    this.borderRadius = 12,
    this.showPlayOverlay = false,
  });

  final CampaignArtworkType artwork;
  final double width;
  final double height;
  final double borderRadius;
  final bool showPlayOverlay;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: SizedBox(
        width: width,
        height: height,
        child: Stack(
          fit: StackFit.expand,
          children: [
            CustomPaint(painter: _CampaignArtworkPainter(artwork)),
            if (showPlayOverlay)
              Center(
                child: Container(
                  width: 30,
                  height: 30,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withValues(alpha: 0.90),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.14),
                        blurRadius: 6,
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.play_arrow_rounded,
                    size: 20,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _CampaignArtworkPainter extends CustomPainter {
  const _CampaignArtworkPainter(this.artwork);

  final CampaignArtworkType artwork;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final rect = Rect.fromLTWH(0, 0, w, h);

    switch (artwork) {
      case CampaignArtworkType.headphones:
        canvas.drawRect(
          rect,
          Paint()
            ..shader = const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFFE7FBFA), Color(0xFF8BE2DB)],
            ).createShader(rect),
        );
        // Studio pedestal highlight
        canvas.drawOval(
          Rect.fromCenter(
            center: Offset(w * 0.5, h * 0.84),
            width: w * 0.62,
            height: h * 0.14,
          ),
          Paint()..color = const Color(0x66FFFFFF),
        );
        // Headband arc
        final arcPaint = Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = w * 0.08
          ..strokeCap = StrokeCap.round
          ..shader = const LinearGradient(
            colors: [Color(0xFF0A8C84), Color(0xFF044F50)],
          ).createShader(rect);
        canvas.drawArc(
          Rect.fromCenter(
            center: Offset(w * 0.5, h * 0.52),
            width: w * 0.46,
            height: h * 0.52,
          ),
          3.14,
          3.14,
          false,
          arcPaint,
        );
        // Ear cups
        final cupPaint = Paint()..color = const Color(0xFF06736E);
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromCenter(
              center: Offset(w * 0.30, h * 0.58),
              width: w * 0.18,
              height: h * 0.28,
            ),
            Radius.circular(w * 0.08),
          ),
          cupPaint,
        );
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromCenter(
              center: Offset(w * 0.70, h * 0.58),
              width: w * 0.18,
              height: h * 0.28,
            ),
            Radius.circular(w * 0.08),
          ),
          cupPaint,
        );
        // Yellow spark rays top-right
        final rayPaint = Paint()
          ..color = AppColors.goldPrimary
          ..strokeWidth = w * 0.032
          ..strokeCap = StrokeCap.round;
        canvas.drawLine(
          Offset(w * 0.76, h * 0.22),
          Offset(w * 0.84, h * 0.15),
          rayPaint,
        );
        canvas.drawLine(
          Offset(w * 0.80, h * 0.31),
          Offset(w * 0.89, h * 0.29),
          rayPaint,
        );

      case CampaignArtworkType.shoes:
        canvas.drawRect(
          rect,
          Paint()
            ..shader = const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFFEEF7FA), Color(0xFFD5EAF2)],
            ).createShader(rect),
        );
        // Stylized sneaker silhouette
        final shoePath = Path()
          ..moveTo(w * 0.18, h * 0.68)
          ..lineTo(w * 0.82, h * 0.68)
          ..quadraticBezierTo(w * 0.86, h * 0.56, w * 0.68, h * 0.52)
          ..lineTo(w * 0.46, h * 0.36)
          ..lineTo(w * 0.24, h * 0.46)
          ..close();
        canvas.drawPath(shoePath, Paint()..color = Colors.white);
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(w * 0.18, h * 0.66, w * 0.64, h * 0.09),
            Radius.circular(w * 0.04),
          ),
          Paint()..color = const Color(0xFFF26D3D),
        );

      case CampaignArtworkType.burger:
        canvas.drawRect(
          rect,
          Paint()
            ..shader = const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFFFFCA08), Color(0xFFF5A80A)],
            ).createShader(rect),
        );
        // Plate
        canvas.drawOval(
          Rect.fromCenter(
            center: Offset(w * 0.5, h * 0.80),
            width: w * 0.72,
            height: h * 0.15,
          ),
          Paint()..color = const Color(0xFFF6F6F6),
        );
        // Top bun
        canvas.drawArc(
          Rect.fromCenter(
            center: Offset(w * 0.5, h * 0.50),
            width: w * 0.52,
            height: h * 0.34,
          ),
          3.14,
          3.14,
          true,
          Paint()..color = const Color(0xFFD97724),
        );
        // Lettuce & patty & bottom bun
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromCenter(
              center: Offset(w * 0.5, h * 0.54),
              width: w * 0.54,
              height: h * 0.08,
            ),
            const Radius.circular(4),
          ),
          Paint()..color = const Color(0xFF43A047),
        );
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromCenter(
              center: Offset(w * 0.5, h * 0.62),
              width: w * 0.52,
              height: h * 0.09,
            ),
            const Radius.circular(4),
          ),
          Paint()..color = const Color(0xFF6D3B1A),
        );
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromCenter(
              center: Offset(w * 0.5, h * 0.71),
              width: w * 0.50,
              height: h * 0.08,
            ),
            const Radius.circular(4),
          ),
          Paint()..color = const Color(0xFFE08B36),
        );

      case CampaignArtworkType.smartphone:
        canvas.drawRect(
          rect,
          Paint()
            ..shader = const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFFEDE7F6), Color(0xFFD1C4E9)],
            ).createShader(rect),
        );
        // Phone body
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromCenter(
              center: Offset(w * 0.52, h * 0.50),
              width: w * 0.42,
              height: h * 0.68,
            ),
            Radius.circular(w * 0.06),
          ),
          Paint()
            ..shader = const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF6A4C93), Color(0xFF3E266B)],
            ).createShader(rect),
        );
        // Camera bump
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(w * 0.35, h * 0.21, w * 0.16, h * 0.18),
            Radius.circular(w * 0.03),
          ),
          Paint()..color = const Color(0xFF281845),
        );
    }
  }

  @override
  bool shouldRepaint(covariant _CampaignArtworkPainter oldDelegate) =>
      oldDelegate.artwork != artwork;
}

/// Golden reward badge showing "Reward / 150 XAF" with mini coin accent,
/// used on Campaign Details and Request Submitted Successfully screens.
class RewardBadgeCard extends StatelessWidget {
  const RewardBadgeCard({
    super.key,
    required this.rewardXaf,
  });

  final int rewardXaf;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 8, 8, 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFFCC822), Color(0xFFF3A707)],
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.goldPrimary.withValues(alpha: 0.28),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'reward_label'.tr,
                style: AppTextStyles.caption(
                  color: const Color(0xFF3D2900),
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 1),
              Text(
                '$rewardXaf XAF',
                style: AppTextStyles.displayTitle(
                  color: const Color(0xFF1F1600),
                  fontSize: 16.5,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
          const SizedBox(width: 6),
          Image.asset(
            AppAssets.iconXafCoins,
            width: 28,
            height: 24,
            fit: BoxFit.contain,
          ),
        ],
      ),
    );
  }
}
