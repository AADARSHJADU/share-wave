import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app/core/constants/app_colors.dart';
import '../../../app/routes/app_routes.dart';

class FaqItemModel {
  const FaqItemModel({
    required this.question,
    required this.answer,
  });

  final String question;
  final String answer;
}

class HelpCenterController extends GetxController {
  final TextEditingController searchController = TextEditingController();
  final RxString searchQuery = ''.obs;
  final RxInt expandedFaqIndex = 0.obs;
  final RxInt selectedHelpTab = 2.obs; // 0: Chat, 1: Email, 2: FAQ

  final List<FaqItemModel> allFaqs = const [
    FaqItemModel(
      question: 'How do I post an ad?',
      answer:
          'Claim a campaign, download the creative, copy the caption, post on your WhatsApp Status, then tap "I have posted".',
    ),
    FaqItemModel(
      question: 'How do I capture proof?',
      answer:
          'Take a clear screenshot or short screen recording showing the campaign creative, your claim code, and at least 100 views without exposing viewer names.',
    ),
    FaqItemModel(
      question: 'Why did my claim fail?',
      answer:
          'Common reasons include posting after the 2-hour window, missing claim code, fewer than 100 views, or submitting duplicate proof. You can appeal within 7 days.',
    ),
    FaqItemModel(
      question: 'When do I get paid?',
      answer:
          'Once our review team approves your evidence (48h target), 150 XAF is credited to your available balance. Withdraw anytime once you reach 1,000 XAF.',
    ),
  ];

  List<FaqItemModel> get filteredFaqs {
    final q = searchQuery.value.trim().toLowerCase();
    if (q.isEmpty) return allFaqs;
    return allFaqs
        .where((f) =>
            f.question.toLowerCase().contains(q) ||
            f.answer.toLowerCase().contains(q))
        .toList();
  }

  void goBack() => Get.back();

  void onSearchChanged(String val) => searchQuery.value = val;

  void selectHelpTab(int idx) {
    selectedHelpTab.value = idx;
    if (idx == 0) {
      Get.snackbar(
        'Live Chat',
        'Support chat agents are available Mon–Sat, 8:00 AM – 6:00 PM.',
        snackPosition: SnackPosition.TOP,
        backgroundColor: AppColors.tealDark,
        colorText: Colors.white,
        margin: const EdgeInsets.all(16),
        borderRadius: 12,
      );
    } else if (idx == 1) {
      Get.snackbar(
        'Email Support',
        'Reach us anytime at support@sharewave.app.',
        snackPosition: SnackPosition.TOP,
        backgroundColor: AppColors.tealDark,
        colorText: Colors.white,
        margin: const EdgeInsets.all(16),
        borderRadius: 12,
      );
    }
  }

  void toggleFaq(int index) {
    expandedFaqIndex.value = expandedFaqIndex.value == index ? -1 : index;
  }

  void openCreateTicket() {
    Get.toNamed(AppRoutes.createTicket);
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}
