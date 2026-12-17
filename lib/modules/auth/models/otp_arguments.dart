/// Flow type for OTP verification so Login and Sign-Up share one controller & view.
enum OtpFlowMode {
  login,
  register,
}

/// Route arguments passed into [AppRoutes.otpVerification] and [AppRoutes.resendCode].
class OtpRouteArguments {
  const OtpRouteArguments({
    required this.formattedPhone,
    required this.mode,
  });

  final String formattedPhone;
  final OtpFlowMode mode;
}
