import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:share_wave/app/routes/app_routes.dart';
import 'package:share_wave/main.dart';
import 'package:share_wave/modules/auth/controllers/auth_step_controller.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  tearDown(() {
    Get.reset();
  });

  testWidgets(
      'Create Account complete flow lands on Home Dashboard',
      (WidgetTester tester) async {
    await tester.binding.setSurfaceSize(const Size(390, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(const ShareWaveApp());

    // 1. Splash -> Welcome
    expect(find.text('Loading your waves...'), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 2300));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();

    // 2. Onboarding (2 pages)
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    // 3. Create Your Account (step 0)
    final stepController = Get.find<AuthStepController>();
    expect(find.text('Create Your\nAccount'), findsOneWidget);
    expect(stepController.currentStep.value, 0);

    await tester.enterText(find.byType(TextField), '677123456');
    await tester.tap(find.text('Continue'));
    await tester.pump(const Duration(milliseconds: 450));
    await tester.pumpAndSettle();

    // 4. Verify Your Mobile Number (step 1)
    expect(find.text('Verify Your\nMobile Number'), findsOneWidget);
    expect(stepController.currentStep.value, 1);

    await tester.enterText(find.byType(TextField), '123456');
    await tester.pump();
    await tester.tap(find.text('Verify & Continue'));
    await tester.pump(const Duration(milliseconds: 450));
    await tester.pumpAndSettle();

    // 5. Verification Successful (step 2)
    expect(find.text('Verification\nSuccessful!'), findsOneWidget);
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    // 6. Complete Your Profile (step 2)
    await tester.enterText(find.byType(TextField), 'Sarah Mbeki');
    await tester.tap(find.text('Select your city'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Douala'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    // 7. Confirm Your Age (step 2)
    await tester.enterText(find.byType(TextField), '24');
    await tester.pump();
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    // 8. Terms & Privacy (step 2)
    await tester.tap(
      find.text('I agree to the Terms of Service and Privacy Policy.'),
    );
    await tester.pump();
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    // 9. Choose Your Interests (step 3)
    await tester.tap(find.text('Fashion & Beauty'));
    await tester.tap(find.text('Food & Restaurants'));
    await tester.tap(find.text('Events & Entertainment'));
    await tester.pump();
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    // 10. Home Dashboard
    expect(find.text('Hello, Sarah!'), findsOneWidget);
    expect(find.text("Today's Placement Limit"), findsOneWidget);
    expect(find.text('My Advertising Activity'), findsOneWidget);
  });

  testWidgets(
      'Login -> Home -> Campaigns -> Campaign Details -> Request Submitted -> My Requests flow',
      (WidgetTester tester) async {
    await tester.binding.setSurfaceSize(const Size(390, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(const ShareWaveApp());
    await tester.pump(const Duration(milliseconds: 2300));
    await tester.pumpAndSettle();

    Get.toNamed(AppRoutes.login);
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), '699112233');
    await tester.tap(find.text('Send Code'));
    await tester.pump(const Duration(milliseconds: 450));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), '654321');
    await tester.pump();
    await tester.tap(find.text('Verify & Login'));
    await tester.pump(const Duration(milliseconds: 450));
    await tester.pumpAndSettle();

    // 1. Home Dashboard
    expect(find.text('Hello, Sarah!'), findsOneWidget);
    expect(find.text('1,500 XAF'), findsWidgets);

    // 2. Switch to Campaigns tab via bottom nav
    await tester.tap(find.text('Campaigns'));
    await tester.pumpAndSettle();
    expect(find.text('Discover Campaigns'), findsOneWidget);
    expect(find.text('Sports Shoes Launch'), findsOneWidget);
    expect(find.text('Campaign Full'), findsOneWidget);

    // 3. Open Campaign Details
    await tester.tap(find.text('New Wireless Headphones').first);
    await tester.pumpAndSettle();
    expect(find.text('Campaign Details'), findsWidgets);
    expect(find.text('CLM-386271'), findsOneWidget);

    // Toggle Instructions
    await tester.tap(find.text('Instructions'));
    await tester.pumpAndSettle();
    expect(find.text('Posting & Evidence Instructions'), findsOneWidget);
    await tester.tap(find.text('Campaign Details').last);
    await tester.pumpAndSettle();

    // 4. Submit Request to Advertise -> Request Submitted Successfully!
    await tester.ensureVisible(find.text('Request to Advertise'));
    await tester.tap(find.text('Request to Advertise'));
    await tester.pump(const Duration(milliseconds: 450));
    await tester.pumpAndSettle();

    expect(find.text('Request Submitted\nSuccessfully!'), findsOneWidget);
    expect(find.text('Awaiting Posting Approval'), findsOneWidget);

    // 5. View My Request -> opens Placements / My Requests tab with updated count
    await tester.ensureVisible(find.text('View My Request'));
    await tester.tap(find.text('View My Request'));
    await tester.pumpAndSettle();
    expect(find.text('My Requests'), findsOneWidget);
    expect(find.text('All (5)'), findsOneWidget);

    // 6. Tap pending request card -> opens My Requests Detail Timeline
    await tester.tap(find.text('New Wireless Headphones').first);
    await tester.pumpAndSettle();
    expect(find.text('Request Timeline'), findsOneWidget);
    expect(find.text('Contact Support'), findsOneWidget);
    await tester.tap(find.text('Back to My Request'));
    await tester.pumpAndSettle();

    // 7. Tap approved request card -> opens Approved to post -> Posting Declaration -> Popup
    await tester.tap(find.text('Sports Shoes Launch').first);
    await tester.pumpAndSettle();
    expect(find.text('Approved to post'), findsOneWidget);
    expect(find.text('Time left to post'), findsOneWidget);

    await tester.ensureVisible(find.text('Start Sharing'));
    await tester.tap(find.text('Start Sharing'));
    await tester.pumpAndSettle();
    expect(find.text('Posting Declaration'), findsOneWidget);
    expect(find.text('Share to WhatsApp'), findsOneWidget);

    await tester.ensureVisible(find.text('I Have Posted'));
    await tester.tap(find.text('I Have Posted'));
    await tester.pumpAndSettle();
    expect(
      find.text('Have you posted this on\nyour status ?'),
      findsOneWidget,
    );
    await tester.tap(find.text('Yes, I Have Posted'));
    await tester.pumpAndSettle();
    expect(find.text('My Requests'), findsOneWidget);
    // Let Get.snackbar's 3-second auto-dismiss timer complete cleanly
    await tester.pump(const Duration(seconds: 4));
    await tester.pumpAndSettle();
  });

  testWidgets(
      'Profile section -> Edit Profile -> Notifications -> Help center -> Create Ticket -> Logout flow',
      (WidgetTester tester) async {
    await tester.binding.setSurfaceSize(const Size(390, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(const ShareWaveApp());
    await tester.pump(const Duration(milliseconds: 2300));
    await tester.pumpAndSettle();

    Get.offAllNamed(AppRoutes.home);
    await tester.pumpAndSettle();

    // 1. Switch to Profile tab
    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    expect(find.text('My Profile'), findsOneWidget);
    expect(find.text('Sarah Mbeki'), findsOneWidget);
    expect(find.text('Verified Account'), findsOneWidget);

    // Switch language from Profile -> Français and verify live UI translation
    await tester.ensureVisible(find.text('Language'));
    await tester.tap(find.text('Language'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Français'));
    await tester.pumpAndSettle();

    expect(find.text('Mon Profil'), findsOneWidget);
    expect(find.text('Informations personnelles'), findsOneWidget);
    expect(find.text('Paramètres du compte'), findsOneWidget);
    expect(find.text('Accueil'), findsOneWidget);

    // Switch back to English
    await tester.ensureVisible(find.text('Langue'));
    await tester.tap(find.text('Langue'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('English').last);
    await tester.pumpAndSettle();
    expect(find.text('My Profile'), findsOneWidget);

    // 2. Open Personal Information -> Edit Profile
    await tester.tap(find.text('Personal Information'));
    await tester.pumpAndSettle();
    expect(find.text('Edit Profile'), findsOneWidget);
    expect(find.text('Profile Update'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.chevron_left_rounded));
    await tester.pumpAndSettle();

    // 3. Open Notification Settings -> toggle Campaign Alerts
    await tester.ensureVisible(find.text('Notification Settings'));
    await tester.tap(find.text('Notification Settings'));
    await tester.pumpAndSettle();
    expect(find.text('Notifications'), findsOneWidget);
    expect(find.text('Campaign Alerts'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.chevron_left_rounded));
    await tester.pumpAndSettle();

    // 4. Open Help & Support -> Help center -> Create Support Ticket
    await tester.ensureVisible(find.text('Help & Support'));
    await tester.tap(find.text('Help & Support'));
    await tester.pumpAndSettle();
    expect(find.text('Help center'), findsOneWidget);
    expect(find.text('How do I post an ad?'), findsOneWidget);

    await tester.ensureVisible(find.text('Create Ticket'));
    await tester.tap(find.text('Create Ticket'));
    await tester.pumpAndSettle();
    expect(find.text('Create Support Ticket'), findsOneWidget);
    expect(find.text('Attach Screenshot'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.chevron_left_rounded));
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.chevron_left_rounded));
    await tester.pumpAndSettle();

    // 5. Log out bottom sheet
    await tester.ensureVisible(find.text('Log out'));
    await tester.tap(find.text('Log out'));
    await tester.pumpAndSettle();
    expect(find.text('Are you sure you want to sign out?'), findsOneWidget);
    await tester.tap(find.text('Yes, Logout'));
    await tester.pumpAndSettle();
    expect(find.text('Turn Your Status'), findsOneWidget);
  });
}
