import 'package:flutter/material.dart';
import '../core/constants/app_assets.dart';
import '../core/theme/app_text_styles.dart';
import 'custom_gold_swoosh.dart';

/// Horizontal ShareWave logo lockup (speech-wave icon + bold "ShareWave" text
/// with the tapered golden curved swoosh underline).
class ShareWaveInlineLogo extends StatelessWidget {
  const ShareWaveInlineLogo({
    super.key,
    this.iconSize = 42,
    this.fontSize = 27,
  });

  final double iconSize;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Image.asset(
          AppAssets.logoIcon,
          width: iconSize,
          height: iconSize,
          fit: BoxFit.contain,
        ),
        const SizedBox(width: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'ShareWave',
              style: AppTextStyles.brandWordmark(fontSize: fontSize),
            ),
            CustomGoldSwoosh(
              width: fontSize * 4.5,
              height: 10,
            ),
          ],
        ),
      ],
    );
  }
}
