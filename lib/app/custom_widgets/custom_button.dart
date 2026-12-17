import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';
import '../core/constants/app_spacing.dart';
import '../core/theme/app_text_styles.dart';

/// Visual style variants supported by [CustomButton].
enum CustomButtonVariant {
  /// Dark-teal gradient pill with subtle right-side wave effect (default).
  primary,

  /// Outlined pill button with light translucent fill (e.g. secondary Login).
  outlined,
}

/// Reusable common button for ShareWave.
///
/// Automatically renders a soft outlined muted state when [onPressed] is `null`,
/// matching the disabled state on Confirm Your Age and Terms & Privacy screens.
class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = CustomButtonVariant.primary,
    this.showArrow = true,
    this.leadingIcon,
    this.trailingIcon,
    this.isLoading = false,
    this.width = double.infinity,
    this.height = AppSpacing.buttonHeight,
    this.borderRadius = AppSpacing.pillRadius,
    this.enableWaveEffect = true,
    this.gradient,
    this.borderColor,
    this.textStyle,
  });

  const CustomButton.primary({
    super.key,
    required this.label,
    required this.onPressed,
    this.showArrow = true,
    this.leadingIcon,
    this.trailingIcon,
    this.isLoading = false,
    this.width = double.infinity,
    this.height = AppSpacing.buttonHeight,
    this.borderRadius = AppSpacing.pillRadius,
    this.enableWaveEffect = true,
    this.gradient,
    this.textStyle,
  })  : variant = CustomButtonVariant.primary,
        borderColor = null;

  const CustomButton.outlined({
    super.key,
    required this.label,
    required this.onPressed,
    this.showArrow = false,
    this.leadingIcon,
    this.trailingIcon,
    this.isLoading = false,
    this.width = double.infinity,
    this.height = AppSpacing.buttonHeight,
    this.borderRadius = AppSpacing.pillRadius,
    this.borderColor = const Color(0xFF4A7177),
    this.textStyle,
  })  : variant = CustomButtonVariant.outlined,
        enableWaveEffect = false,
        gradient = null;

  final String label;
  final VoidCallback? onPressed;
  final CustomButtonVariant variant;
  final bool showArrow;
  final Widget? leadingIcon;
  final Widget? trailingIcon;
  final bool isLoading;
  final double? width;
  final double height;
  final double borderRadius;
  final bool enableWaveEffect;
  final Gradient? gradient;
  final Color? borderColor;
  final TextStyle? textStyle;

  @override
  Widget build(BuildContext context) {
    final isDisabled = onPressed == null;

    if (variant == CustomButtonVariant.outlined) {
      return SizedBox(
        width: width,
        height: height,
        child: OutlinedButton(
          onPressed: (isDisabled || isLoading) ? null : onPressed,
          style: OutlinedButton.styleFrom(
            backgroundColor: Colors.white.withValues(alpha: 0.55),
            foregroundColor: AppColors.textBrandTeal,
            side: BorderSide(
              color: borderColor ?? const Color(0xFF4A7177),
              width: 1.25,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(borderRadius),
            ),
          ),
          child: _buildContent(
            defaultTextColor: AppColors.textBrandTeal,
            spinnerColor: AppColors.textBrandTeal,
          ),
        ),
      );
    }

    if (isDisabled) {
      return Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: const Color(0xFFF7FAFC),
          borderRadius: BorderRadius.circular(borderRadius),
          border: Border.all(
            color: const Color(0xFFDCE4EC),
            width: 1.15,
          ),
        ),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: _buildContent(
              defaultTextColor: const Color(0xFF607080),
              spinnerColor: const Color(0xFF607080),
            ),
          ),
        ),
      );
    }

    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius),
        boxShadow: [
          BoxShadow(
            color: AppColors.tealDarkest.withValues(alpha: 0.24),
            blurRadius: 16,
            offset: const Offset(0, 7),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(borderRadius),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: isLoading ? null : onPressed,
          splashColor: Colors.white.withValues(alpha: 0.14),
          highlightColor: Colors.white.withValues(alpha: 0.08),
          child: Ink(
            decoration: BoxDecoration(
              gradient: gradient ?? AppColors.primaryButtonGradient,
              borderRadius: BorderRadius.circular(borderRadius),
            ),
            child: Stack(
              fit: StackFit.expand,
              children: [
                if (enableWaveEffect)
                  const CustomPaint(
                    painter: _ButtonWaveEffectPainter(),
                  ),
                Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: _buildContent(
                      defaultTextColor: Colors.white,
                      spinnerColor: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildContent({
    required Color defaultTextColor,
    required Color spinnerColor,
  }) {
    if (isLoading) {
      return SizedBox(
        width: 22,
        height: 22,
        child: CircularProgressIndicator(
          strokeWidth: 2.4,
          valueColor: AlwaysStoppedAnimation<Color>(spinnerColor),
        ),
      );
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (leadingIcon != null) ...[
          leadingIcon!,
          const SizedBox(width: 8),
        ],
        Flexible(
          child: Text(
            label,
            overflow: TextOverflow.ellipsis,
            style: textStyle ?? AppTextStyles.buttonLabel(color: defaultTextColor),
          ),
        ),
        if (trailingIcon != null) ...[
          const SizedBox(width: 10),
          trailingIcon!,
        ] else if (showArrow) ...[
          const SizedBox(width: 10),
          Icon(
            Icons.arrow_forward_rounded,
            color: defaultTextColor,
            size: 20,
          ),
        ],
      ],
    );
  }
}

/// Paints the subtle translucent curved wave accent on the right side of [CustomButton].
class _ButtonWaveEffectPainter extends CustomPainter {
  const _ButtonWaveEffectPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final outerWave = Path()
      ..moveTo(w * 0.72, h)
      ..cubicTo(w * 0.78, h * 0.56, w * 0.88, h * 0.18, w, h * 0.05)
      ..lineTo(w, h)
      ..close();

    final outerPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.bottomLeft,
        end: Alignment.topRight,
        colors: [
          Color(0x2819B09E),
          Color(0x45129A8A),
        ],
      ).createShader(Rect.fromLTWH(w * 0.70, 0, w * 0.30, h));
    canvas.drawPath(outerWave, outerPaint);

    final innerWave = Path()
      ..moveTo(w * 0.80, h)
      ..cubicTo(w * 0.84, h * 0.62, w * 0.92, h * 0.38, w, h * 0.28)
      ..lineTo(w, h)
      ..close();

    final innerPaint = Paint()..color = const Color(0x3820C2AE);
    canvas.drawPath(innerWave, innerPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
