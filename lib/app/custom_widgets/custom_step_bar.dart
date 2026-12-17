import 'package:flutter/material.dart';
import '../core/constants/app_assets.dart';

/// Animated multi-step progress bar for account creation and verification flows
/// built from the renamed step icon and connector assets.
class CustomStepBar extends StatelessWidget {
  const CustomStepBar({
    super.key,
    this.totalSteps = 4,
    required this.currentStep,
  });

  final int totalSteps;

  /// Zero-based active step index.
  /// Every index `< currentStep` renders completed (`step_completed.png`),
  /// `== currentStep` renders active (`step_active.png`),
  /// and `> currentStep` renders upcoming (`step_upcoming.png`).
  final int currentStep;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: List.generate(totalSteps * 2 - 1, (index) {
        if (index.isOdd) {
          final leftStep = index ~/ 2;
          final isCompletedLine = leftStep < currentStep;
          return AnimatedCrossFade(
            duration: const Duration(milliseconds: 260),
            crossFadeState: isCompletedLine
                ? CrossFadeState.showFirst
                : CrossFadeState.showSecond,
            firstChild: Image.asset(
              AppAssets.stepLineActive,
              width: 34,
              height: 2.5,
              fit: BoxFit.fill,
            ),
            secondChild: Image.asset(
              AppAssets.stepLineInactive,
              width: 34,
              height: 2.5,
              fit: BoxFit.fill,
            ),
          );
        }

        final stepIndex = index ~/ 2;
        final Widget nodeWidget;
        if (stepIndex < currentStep) {
          nodeWidget = Image.asset(
            AppAssets.stepCompleted,
            key: ValueKey('step_${stepIndex}_completed'),
            width: 22,
            height: 22,
            fit: BoxFit.contain,
          );
        } else if (stepIndex == currentStep) {
          nodeWidget = Image.asset(
            AppAssets.stepActive,
            key: ValueKey('step_${stepIndex}_active'),
            width: 22,
            height: 22,
            fit: BoxFit.contain,
          );
        } else {
          nodeWidget = Image.asset(
            AppAssets.stepUpcoming,
            key: ValueKey('step_${stepIndex}_upcoming'),
            width: 14,
            height: 14,
            fit: BoxFit.contain,
          );
        }

        return SizedBox(
          width: 22,
          height: 22,
          child: Center(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 240),
              transitionBuilder: (child, animation) => ScaleTransition(
                scale: animation,
                child: FadeTransition(opacity: animation, child: child),
              ),
              child: nodeWidget,
            ),
          ),
        );
      }),
    );
  }
}
