import 'package:flutter/material.dart';
import '../core/constants/app_assets.dart';
import '../core/constants/app_colors.dart';

/// Background wave effects available across ShareWave screens.
enum AppBackgroundEffect {
  splash,
  softCurves,
  bottomWaves,
}

/// Reusable screen background widget that renders the selected [effect]
/// beneath [child], keeping screens free of duplicated backdrop code.
class CustomScreenBackground extends StatelessWidget {
  const CustomScreenBackground({
    super.key,
    required this.effect,
    required this.child,
    this.useSafeArea = true,
  });

  final AppBackgroundEffect effect;
  final Widget child;
  final bool useSafeArea;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.background,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Positioned.fill(
            child: IgnorePointer(child: _buildEffectLayer(context)),
          ),
          if (useSafeArea) SafeArea(child: child) else child,
        ],
      ),
    );
  }

  Widget _buildEffectLayer(BuildContext context) {
    switch (effect) {
      case AppBackgroundEffect.splash:
        return LayoutBuilder(
          builder: (context, constraints) {
            return Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: EdgeInsets.only(bottom: constraints.maxHeight * 0.12),
                child: SizedBox(
                  width: constraints.maxWidth,
                  height: constraints.maxHeight * 0.30,
                  child: CustomPaint(
                    painter: _SplashWaveEffectPainter(),
                  ),
                ),
              ),
            );
          },
        );

      case AppBackgroundEffect.softCurves:
        return Image.asset(
          AppAssets.softCurvesWave,
          fit: BoxFit.cover,
          alignment: Alignment.center,
        );

      case AppBackgroundEffect.bottomWaves:
        return Align(
          alignment: Alignment.bottomCenter,
          child: Image.asset(
            AppAssets.bottomWaves,
            width: double.infinity,
            fit: BoxFit.fitWidth,
            alignment: Alignment.bottomCenter,
          ),
        );
    }
  }
}

/// Vector painter replicating the Splash screen's layered translucent
/// emerald-teal ribbon waves and thin golden accent arc.
class _SplashWaveEffectPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final mistPath = Path()
      ..moveTo(0, h * 0.44)
      ..cubicTo(w * 0.25, h * 0.32, w * 0.46, h * 0.62, w * 0.72, h * 0.38)
      ..cubicTo(w * 0.86, h * 0.25, w * 0.94, h * 0.16, w, h * 0.16)
      ..lineTo(w, h * 0.62)
      ..cubicTo(w * 0.74, h * 0.78, w * 0.42, h * 0.98, 0, h * 0.98)
      ..close();

    final mistPaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Color(0x55A7ECE2),
          Color(0x18A7ECE2),
          Color(0x00FFFFFF),
        ],
      ).createShader(Rect.fromLTWH(0, h * 0.15, w, h * 0.85));
    canvas.drawPath(mistPath, mistPaint);

    final backWavePath = Path()
      ..moveTo(0, h * 0.56)
      ..cubicTo(w * 0.22, h * 0.40, w * 0.45, h * 0.56, w * 0.68, h * 0.28)
      ..cubicTo(w * 0.80, h * 0.12, w * 0.92, h * 0.06, w, h * 0.06)
      ..lineTo(w, h * 0.50)
      ..cubicTo(w * 0.75, h * 0.64, w * 0.42, h * 0.80, 0, h * 0.66)
      ..close();

    final backWavePaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.centerLeft,
        end: Alignment.centerRight,
        colors: [
          Color(0x337CE0D3),
          Color(0x558FE8DC),
          Color(0x66B7EFE7),
        ],
      ).createShader(Rect.fromLTWH(0, 0, w, h));
    canvas.drawPath(backWavePath, backWavePaint);

    final midWavePath = Path()
      ..moveTo(0, h * 0.26)
      ..cubicTo(w * 0.20, h * 0.16, w * 0.36, h * 0.44, w * 0.62, h * 0.42)
      ..cubicTo(w * 0.80, h * 0.40, w * 0.91, h * 0.26, w, h * 0.22)
      ..lineTo(w, h * 0.56)
      ..cubicTo(w * 0.82, h * 0.70, w * 0.52, h * 0.76, w * 0.28, h * 0.58)
      ..cubicTo(w * 0.14, h * 0.48, w * 0.06, h * 0.48, 0, h * 0.52)
      ..close();

    final midWavePaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.centerLeft,
        end: Alignment.centerRight,
        colors: [
          Color(0xCC1BA393),
          Color(0xAA0C7E75),
          Color(0x8837C7B2),
        ],
      ).createShader(Rect.fromLTWH(0, 0, w, h));
    canvas.drawPath(midWavePath, midWavePaint);

    final deepWavePath = Path()
      ..moveTo(0, h * 0.30)
      ..cubicTo(w * 0.18, h * 0.22, w * 0.36, h * 0.58, w * 0.64, h * 0.56)
      ..cubicTo(w * 0.82, h * 0.55, w * 0.92, h * 0.46, w, h * 0.42)
      ..lineTo(w, h * 0.64)
      ..cubicTo(w * 0.86, h * 0.79, w * 0.68, h * 0.74, w * 0.46, h * 0.64)
      ..cubicTo(w * 0.26, h * 0.55, w * 0.12, h * 0.46, 0, h * 0.52)
      ..close();

    final deepWavePaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Color(0xEE045B5B),
          Color(0xE60B7B73),
          Color(0xEE18B29D),
        ],
      ).createShader(Rect.fromLTWH(0, 0, w, h));
    canvas.drawPath(deepWavePath, deepWavePaint);

    final rightHighlightPath = Path()
      ..moveTo(w * 0.48, h * 0.64)
      ..cubicTo(w * 0.68, h * 0.48, w * 0.84, h * 0.30, w, h * 0.28)
      ..lineTo(w, h * 0.52)
      ..cubicTo(w * 0.85, h * 0.62, w * 0.66, h * 0.70, w * 0.48, h * 0.64)
      ..close();

    final highlightPaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.centerLeft,
        end: Alignment.centerRight,
        colors: [
          Color(0x8835CBB7),
          Color(0xBB1CA995),
        ],
      ).createShader(Rect.fromLTWH(w * 0.48, h * 0.25, w * 0.52, h * 0.45));
    canvas.drawPath(rightHighlightPath, highlightPaint);

    final goldCurve = Path()
      ..moveTo(0, h * 0.16)
      ..cubicTo(w * 0.24, h * 0.10, w * 0.42, h * 0.48, w * 0.64, h * 0.67)
      ..cubicTo(w * 0.78, h * 0.78, w * 0.90, h * 0.70, w, h * 0.61);

    final goldPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round
      ..shader = const LinearGradient(
        colors: [
          Color(0xFFF5A80A),
          Color(0xFFF7C343),
          Color(0x88F5A80A),
        ],
      ).createShader(Rect.fromLTWH(0, 0, w, h));
    canvas.drawPath(goldCurve, goldPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
