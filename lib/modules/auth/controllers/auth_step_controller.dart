import 'package:get/get.dart';

/// Reactive GetX controller tracking the promoter's multi-step
/// account creation progress across screens.
class AuthStepController extends GetxController {
  static const int totalRegistrationSteps = 4;

  /// Zero-based active step:
  /// - 0: Welcome / Intro
  /// - 1: Create Your Account (Mobile Number)
  /// - 2: Verify Your Mobile Number (OTP)
  /// - 3: Profile / Categories Setup (or 4 when all steps completed)
  final RxInt currentStep = 0.obs;

  void setStep(int step) {
    currentStep.value = step.clamp(0, totalRegistrationSteps);
  }

  void nextStep() {
    if (currentStep.value < totalRegistrationSteps) {
      currentStep.value++;
    }
  }

  void previousStep() {
    if (currentStep.value > 0) {
      currentStep.value--;
    }
  }

  void reset() {
    currentStep.value = 0;
  }
}
