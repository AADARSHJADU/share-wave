import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app/core/constants/app_colors.dart';
import '../../../app/core/constants/app_spacing.dart';
import '../../../app/core/theme/app_text_styles.dart';
import '../../../app/custom_widgets/custom_widgets.dart';
import '../controllers/policy_detail_controller.dart';

class PolicyDetailView extends GetView<PolicyDetailController> {
  const PolicyDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    final doc = controller.document;

    return Scaffold(
      backgroundColor: const Color(0xFFF3F9F8),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.horizontalPage,
          ),
          child: Column(
            children: [
              const SizedBox(height: 12),
              Row(
                children: [
                  CustomBackButton(onPressed: controller.goBack),
                  Expanded(
                    child: Text(
                      doc.appBarTitle,
                      textAlign: TextAlign.center,
                      style: AppTextStyles.displayTitle(
                        color: AppColors.textPrimary,
                        fontSize: 19,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  const SizedBox(width: 40),
                ],
              ),
              const SizedBox(height: 20),
              Expanded(
                child: Container(
                  width: double.infinity,
                  margin: const EdgeInsets.only(bottom: 20),
                  padding: const EdgeInsets.fromLTRB(18, 20, 18, 24),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceWhite,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.03),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (doc.lastUpdated != null) ...[
                          Text(
                            doc.lastUpdated!,
                            style: AppTextStyles.fieldLabel(
                              color: AppColors.textPrimary,
                            ).copyWith(fontSize: 14),
                          ),
                          const SizedBox(height: 14),
                        ],
                        for (var i = 0; i < doc.paragraphs.length; i++) ...[
                          Text(
                            doc.paragraphs[i],
                            style: AppTextStyles.bodySubtitle(
                              color: AppColors.textSecondary,
                              fontSize: 13.5,
                              height: 1.5,
                            ),
                          ),
                          if (i < doc.paragraphs.length - 1)
                            const SizedBox(height: 14),
                        ],
                        if (doc.sectionHeading != null) ...[
                          const SizedBox(height: 20),
                          Text(
                            doc.sectionHeading!,
                            style: AppTextStyles.displayTitle(
                              color: AppColors.textPrimary,
                              fontSize: 16.5,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 12),
                        ],
                        for (var i = 0; i < doc.numberedItems.length; i++) ...[
                          _NumberedPolicyItem(
                            number: i + 1,
                            text: doc.numberedItems[i],
                          ),
                          if (i < doc.numberedItems.length - 1)
                            const SizedBox(height: 14),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NumberedPolicyItem extends StatelessWidget {
  const _NumberedPolicyItem({
    required this.number,
    required this.text,
  });

  final int number;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 22,
          child: Text(
            '$number.',
            style: AppTextStyles.bodySubtitle(
              color: AppColors.textSecondary,
              fontSize: 13.5,
              height: 1.5,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        Expanded(
          child: Text(
            text,
            style: AppTextStyles.bodySubtitle(
              color: AppColors.textSecondary,
              fontSize: 13.5,
              height: 1.5,
            ),
          ),
        ),
      ],
    );
  }
}
