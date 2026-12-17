import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';

/// Tapered golden curved swoosh underline used beneath the ShareWave wordmark
/// and auth/verification headings.
class CustomGoldSwoosh extends StatelessWidget {
  const CustomGoldSwoosh({
    super.key,
    this.width = 132,
    this.height = 12,
  });

  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: CustomPaint(
        painter: _GoldSwooshRibbonPainter(),
      ),
    );
  }
}

class _GoldSwooshRibbonPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Filled tapered ribbon matching the exact swoosh asset silhouette:
    // razor-thin pale-gold tip on the left, subtle crest, slight dip,
    // and thicker upturned amber tip on the right.
    final path = Path()
      ..moveTo(0, h * 0.88)
      ..cubicTo(
        w * 0.20,
        h * 0.28,
        w * 0.42,
        h * 0.26,
        w * 0.66,
        h * 0.56,
      )
      ..cubicTo(
        w * 0.82,
        h * 0.74,
        w * 0.93,
        h * 0.56,
        w,
        h * 0.04,
      )
      ..cubicTo(
        w * 0.95,
        h * 0.78,
        w * 0.82,
        h * 1.02,
        w * 0.60,
        h * 0.82,
      )
      ..cubicTo(
        w * 0.38,
        h * 0.58,
        w * 0.18,
        h * 0.54,
        0,
        h * 0.88,
      )
      ..close();

    final paint = Paint()
      ..style = PaintingStyle.fill
      ..shader = const LinearGradient(
        begin: Alignment.centerLeft,
        end: Alignment.centerRight,
        colors: [
          Color(0x66FCE29A),
          Color(0xDDF9C74F),
          AppColors.goldPrimary,
        ],
        stops: [0.0, 0.45, 1.0],
      ).createShader(Rect.fromLTWH(0, 0, w, h));

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
