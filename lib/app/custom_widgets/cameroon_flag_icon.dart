import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';

/// Crisp vector Cameroon flag (green, red with central yellow star, yellow).
class CameroonFlagIcon extends StatelessWidget {
  const CameroonFlagIcon({
    super.key,
    this.width = 22,
    this.height = 15,
  });

  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(2.5),
      child: SizedBox(
        width: width,
        height: height,
        child: CustomPaint(
          painter: _CameroonFlagPainter(),
        ),
      ),
    );
  }
}

class _CameroonFlagPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final third = size.width / 3;

    canvas.drawRect(
      Rect.fromLTWH(0, 0, third, size.height),
      Paint()..color = AppColors.cameroonGreen,
    );
    canvas.drawRect(
      Rect.fromLTWH(third, 0, third, size.height),
      Paint()..color = AppColors.cameroonRed,
    );
    canvas.drawRect(
      Rect.fromLTWH(third * 2, 0, third, size.height),
      Paint()..color = AppColors.cameroonYellow,
    );

    final center = Offset(size.width / 2, size.height / 2);
    final outerR = size.height * 0.23;
    final innerR = outerR * 0.4;
    final starPath = Path();

    for (var i = 0; i < 10; i++) {
      final radius = i.isEven ? outerR : innerR;
      final angle = -math.pi / 2 + (i * math.pi / 5);
      final point = Offset(
        center.dx + radius * math.cos(angle),
        center.dy + radius * math.sin(angle),
      );
      if (i == 0) {
        starPath.moveTo(point.dx, point.dy);
      } else {
        starPath.lineTo(point.dx, point.dy);
      }
    }
    starPath.close();

    canvas.drawPath(
      starPath,
      Paint()..color = AppColors.cameroonYellow,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
