import 'package:get/get.dart';
import '../../modules/auth/bindings/login_binding.dart';
import '../../modules/auth/bindings/otp_binding.dart';
import '../../modules/auth/bindings/register_binding.dart';
import '../../modules/auth/bindings/resend_code_binding.dart';
import '../../modules/auth/bindings/verification_success_binding.dart';
import '../../modules/auth/views/login_view.dart';
import '../../modules/auth/views/otp_verification_view.dart';
import '../../modules/auth/views/register_view.dart';
import '../../modules/auth/views/resend_code_view.dart';
import '../../modules/auth/views/verification_success_view.dart';
import '../../modules/campaigns/bindings/approved_to_post_binding.dart';
import '../../modules/campaigns/bindings/campaign_details_binding.dart';
import '../../modules/campaigns/bindings/posting_declaration_binding.dart';
import '../../modules/campaigns/bindings/request_detail_binding.dart';
import '../../modules/campaigns/bindings/request_submitted_binding.dart';
import '../../modules/campaigns/views/approved_to_post_view.dart';
import '../../modules/campaigns/views/campaign_details_view.dart';
import '../../modules/campaigns/views/posting_declaration_view.dart';
import '../../modules/campaigns/views/request_detail_view.dart';
import '../../modules/campaigns/views/request_submitted_view.dart';
import '../../modules/home/bindings/home_binding.dart';
import '../../modules/home/views/home_view.dart';
import '../../modules/onboarding/bindings/onboarding_binding.dart';
import '../../modules/onboarding/views/onboarding_view.dart';
import '../../modules/profile/bindings/edit_profile_binding.dart';
import '../../modules/profile/views/edit_profile_view.dart';
import '../../modules/profile/views/notification_settings_view.dart';
import '../../modules/profile_setup/bindings/choose_interests_binding.dart';
import '../../modules/profile_setup/bindings/complete_profile_binding.dart';
import '../../modules/profile_setup/bindings/confirm_age_binding.dart';
import '../../modules/profile_setup/bindings/policy_detail_binding.dart';
import '../../modules/profile_setup/bindings/terms_privacy_binding.dart';
import '../../modules/profile_setup/views/choose_interests_view.dart';
import '../../modules/profile_setup/views/complete_profile_view.dart';
import '../../modules/profile_setup/views/confirm_age_view.dart';
import '../../modules/profile_setup/views/policy_detail_view.dart';
import '../../modules/profile_setup/views/terms_privacy_view.dart';
import '../../modules/splash/bindings/splash_binding.dart';
import '../../modules/splash/views/splash_view.dart';
import '../../modules/support/bindings/create_ticket_binding.dart';
import '../../modules/support/bindings/help_center_binding.dart';
import '../../modules/support/views/create_ticket_view.dart';
import '../../modules/support/views/help_center_view.dart';
import '../../modules/welcome/bindings/welcome_binding.dart';
import '../../modules/welcome/views/welcome_view.dart';
import 'app_routes.dart';

/// Central GetPage route table with per-module Bindings.
abstract final class AppPages {
  AppPages._();

  static const String initial = AppRoutes.splash;

  static final List<GetPage<dynamic>> pages = [
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashView(),
      binding: SplashBinding(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: AppRoutes.welcome,
      page: () => const WelcomeView(),
      binding: WelcomeBinding(),
      transition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 350),
    ),
    GetPage(
      name: AppRoutes.onboarding,
      page: () => const OnboardingView(),
      binding: OnboardingBinding(),
      transition: Transition.rightToLeftWithFade,
      transitionDuration: const Duration(milliseconds: 300),
    ),
    GetPage(
      name: AppRoutes.login,
      page: () => const LoginView(),
      binding: LoginBinding(),
      transition: Transition.rightToLeftWithFade,
      transitionDuration: const Duration(milliseconds: 300),
    ),
    GetPage(
      name: AppRoutes.register,
      page: () => const RegisterView(),
      binding: RegisterBinding(),
      transition: Transition.rightToLeftWithFade,
      transitionDuration: const Duration(milliseconds: 300),
    ),
    GetPage(
      name: AppRoutes.otpVerification,
      page: () => const OtpVerificationView(),
      binding: OtpBinding(),
      transition: Transition.rightToLeftWithFade,
      transitionDuration: const Duration(milliseconds: 300),
    ),
    GetPage(
      name: AppRoutes.resendCode,
      page: () => const ResendCodeView(),
      binding: ResendCodeBinding(),
      transition: Transition.rightToLeftWithFade,
      transitionDuration: const Duration(milliseconds: 300),
    ),
    GetPage(
      name: AppRoutes.verificationSuccess,
      page: () => const VerificationSuccessView(),
      binding: VerificationSuccessBinding(),
      transition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 300),
    ),
    GetPage(
      name: AppRoutes.completeProfile,
      page: () => const CompleteProfileView(),
      binding: CompleteProfileBinding(),
      transition: Transition.rightToLeftWithFade,
      transitionDuration: const Duration(milliseconds: 300),
    ),
    GetPage(
      name: AppRoutes.confirmAge,
      page: () => const ConfirmAgeView(),
      binding: ConfirmAgeBinding(),
      transition: Transition.rightToLeftWithFade,
      transitionDuration: const Duration(milliseconds: 300),
    ),
    GetPage(
      name: AppRoutes.termsPrivacy,
      page: () => const TermsPrivacyView(),
      binding: TermsPrivacyBinding(),
      transition: Transition.rightToLeftWithFade,
      transitionDuration: const Duration(milliseconds: 300),
    ),
    GetPage(
      name: AppRoutes.policyDetail,
      page: () => const PolicyDetailView(),
      binding: PolicyDetailBinding(),
      transition: Transition.rightToLeftWithFade,
      transitionDuration: const Duration(milliseconds: 300),
    ),
    GetPage(
      name: AppRoutes.chooseInterests,
      page: () => const ChooseInterestsView(),
      binding: ChooseInterestsBinding(),
      transition: Transition.rightToLeftWithFade,
      transitionDuration: const Duration(milliseconds: 300),
    ),
    GetPage(
      name: AppRoutes.home,
      page: () => const HomeView(),
      binding: HomeBinding(),
      transition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 320),
    ),
    GetPage(
      name: AppRoutes.campaignDetails,
      page: () => const CampaignDetailsView(),
      binding: CampaignDetailsBinding(),
      transition: Transition.rightToLeftWithFade,
      transitionDuration: const Duration(milliseconds: 300),
    ),
    GetPage(
      name: AppRoutes.requestSubmitted,
      page: () => const RequestSubmittedView(),
      binding: RequestSubmittedBinding(),
      transition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 300),
    ),
    GetPage(
      name: AppRoutes.requestDetail,
      page: () => const RequestDetailView(),
      binding: RequestDetailBinding(),
      transition: Transition.rightToLeftWithFade,
      transitionDuration: const Duration(milliseconds: 300),
    ),
    GetPage(
      name: AppRoutes.approvedToPost,
      page: () => const ApprovedToPostView(),
      binding: ApprovedToPostBinding(),
      transition: Transition.rightToLeftWithFade,
      transitionDuration: const Duration(milliseconds: 300),
    ),
    GetPage(
      name: AppRoutes.postingDeclaration,
      page: () => const PostingDeclarationView(),
      binding: PostingDeclarationBinding(),
      transition: Transition.rightToLeftWithFade,
      transitionDuration: const Duration(milliseconds: 300),
    ),
    GetPage(
      name: AppRoutes.editProfile,
      page: () => const EditProfileView(),
      binding: EditProfileBinding(),
      transition: Transition.rightToLeftWithFade,
      transitionDuration: const Duration(milliseconds: 300),
    ),
    GetPage(
      name: AppRoutes.notificationSettings,
      page: () => const NotificationSettingsView(),
      transition: Transition.rightToLeftWithFade,
      transitionDuration: const Duration(milliseconds: 300),
    ),
    GetPage(
      name: AppRoutes.helpCenter,
      page: () => const HelpCenterView(),
      binding: HelpCenterBinding(),
      transition: Transition.rightToLeftWithFade,
      transitionDuration: const Duration(milliseconds: 300),
    ),
    GetPage(
      name: AppRoutes.createTicket,
      page: () => const CreateTicketView(),
      binding: CreateTicketBinding(),
      transition: Transition.rightToLeftWithFade,
      transitionDuration: const Duration(milliseconds: 300),
    ),
  ];
}
