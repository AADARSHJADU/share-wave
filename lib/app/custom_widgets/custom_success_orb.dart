import 'dart:math' as math;
import 'package:flutter/material.dart';

/// Custom 3D-styled glossy emerald verification sphere with orbital ring
/// and crisp white checkmark, used on the Verification Successful screen.
class CustomSuccessOrb extends StatelessWidget {
  const CustomSuccessOrb({
    super.key,
    this.size = 156,
  });

  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _SuccessOrbPainter(),
      ),
    );
  }
}

class _SuccessOrbPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height * 0.46;
    final outerRadius = size.width * 0.37;
    final innerRadius = size.width * 0.255;

    // 1. Soft floor shadow
    final shadowRect = Rect.fromCenter(
      center: Offset(cx, size.height * 0.90),
      width: size.width * 0.52,
      height: size.height * 0.08,
    );
    canvas.drawOval(
      shadowRect,
      Paint()
        ..shader = RadialGradient(
          colors: [
            const Color(0x40045D5D),
            const Color(0x14045D5D),
            Colors.transparent,
          ],
        ).createShader(shadowRect),
    );

    // 2. Back half of tilted emerald orbital ring (drawn behind the sphere)
    _drawOrbitalArc(
      canvas,
      center: Offset(cx, cy),
      rx: size.width * 0.44,
      ry: size.width * 0.17,
      rotation: -0.48,
      startAngle: math.pi,
      sweepAngle: math.pi,
      strokeWidth: size.width * 0.042,
      isBack: true,
    );

    // 3. Outer glass bubble shell
    final glassRect = Rect.fromCircle(center: Offset(cx, cy), radius: outerRadius);
    canvas.drawCircle(
      Offset(cx, cy),
      outerRadius,
      Paint()
        ..shader = const RadialGradient(
          center: Alignment(-0.35, -0.40),
          radius: 1.0,
          colors: [
            Color(0x55FFFFFF),
            Color(0x38BEEFEA),
            Color(0x5575D6CB),
          ],
        ).createShader(glassRect),
    );
    canvas.drawCircle(
      Offset(cx, cy),
      outerRadius,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.6
        ..shader = const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xAA4BBDB0),
            Color(0x44FFFFFF),
            Color(0xAA179B79),
          ],
        ).createShader(glassRect),
    );

    // 4. Inner glossy green sphere
    final innerRect = Rect.fromCircle(center: Offset(cx, cy), radius: innerRadius);
    canvas.drawCircle(
      Offset(cx, cy),
      innerRadius,
      Paint()
        ..shader = const RadialGradient(
          center: Alignment(-0.35, -0.45),
          radius: 0.95,
          colors: [
            Color(0xFF7BE88C),
            Color(0xFF21B768),
            Color(0xFF0A8C56),
          ],
        ).createShader(innerRect),
    );

    // Top-left specular highlight on inner sphere
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(cx - innerRadius * 0.28, cy - innerRadius * 0.40),
        width: innerRadius * 0.85,
        height: innerRadius * 0.48,
      ),
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0x70FFFFFF),
            Color(0x00FFFFFF),
          ],
        ).createShader(innerRect),
    );

    // 5. Crisp white rounded checkmark with subtle drop shadow
    final checkPath = Path()
      ..moveTo(cx - innerRadius * 0.40, cy + innerRadius * 0.02)
      ..lineTo(cx - innerRadius * 0.10, cy + innerRadius * 0.30)
      ..lineTo(cx + innerRadius * 0.44, cy - innerRadius * 0.28);

    canvas.drawPath(
      checkPath.shift(const Offset(0, 2.5)),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = size.width * 0.078
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..color = const Color(0x38055E3A),
    );
    canvas.drawPath(
      checkPath,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = size.width * 0.078
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..color = Colors.white,
    );

    // 6. Front half of tilted emerald orbital ring
    _drawOrbitalArc(
      canvas,
      center: Offset(cx, cy),
      rx: size.width * 0.44,
      ry: size.width * 0.17,
      rotation: -0.48,
      startAngle: 0,
      sweepAngle: math.pi,
      strokeWidth: size.width * 0.044,
      isBack: false,
    );
  }

  void _drawOrbitalArc(
    Canvas canvas, {
    required Offset center,
    required double rx,
    required double ry,
    required double rotation,
    required double startAngle,
    required double sweepAngle,
    required double strokeWidth,
    required bool isBack,
  }) {
    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.rotate(rotation);

    final rect = Rect.fromCenter(
      center: Offset.zero,
      width: rx * 2,
      height: ry * 2,
    );

    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..shader = LinearGradient(
        colors: isBack
            ? const [
                Color(0xBB0C8F58),
                Color(0xAA47CF8B),
                Color(0xBB0B7D55),
              ]
            : const [
                Color(0xFF14A86B),
                Color(0xFF7BE89D),
                Color(0xFF0E905B),
              ],
      ).createShader(rect);

    canvas.drawArc(rect, startAngle, sweepAngle, false, paint);
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
