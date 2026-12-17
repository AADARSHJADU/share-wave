import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';
import '../core/theme/app_text_styles.dart';

/// Soft mint circular badge containing a crisp white shield with "18+"
/// for the Confirm Your Age screen.
class CustomAgeShieldBadge extends StatelessWidget {
  const CustomAgeShieldBadge({
    super.key,
    this.size = 132,
  });

  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        color: Color(0xFFD1EEE6),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          CustomPaint(
            size: Size(size * 0.60, size * 0.66),
            painter: _ShieldPainter(),
          ),
          Padding(
            padding: EdgeInsets.only(bottom: size * 0.03),
            child: Text(
              '18+',
              style: AppTextStyles.displayTitle(
                color: const Color(0xFF007978),
                fontSize: size * 0.24,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ShieldPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final path = Path()
      ..moveTo(w * 0.50, 0)
      ..cubicTo(w * 0.66, h * 0.11, w * 0.84, h * 0.14, w * 0.96, h * 0.16)
      ..quadraticBezierTo(w, h * 0.17, w * 0.99, h * 0.24)
      ..cubicTo(w * 0.97, h * 0.64, w * 0.78, h * 0.86, w * 0.50, h)
      ..cubicTo(w * 0.22, h * 0.86, w * 0.03, h * 0.64, w * 0.01, h * 0.24)
      ..quadraticBezierTo(0, h * 0.17, w * 0.04, h * 0.16)
      ..cubicTo(w * 0.16, h * 0.14, w * 0.34, h * 0.11, w * 0.50, 0)
      ..close();

    canvas.drawPath(
      path,
      Paint()..color = AppColors.surfaceWhite,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
