import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import '../../../app/core/constants/app_assets.dart';
import '../../../app/core/constants/app_colors.dart';
import '../../../app/core/constants/app_spacing.dart';
import '../../../app/core/theme/app_text_styles.dart';
import '../../../app/custom_widgets/custom_widgets.dart';
import '../controllers/create_ticket_controller.dart';

class CreateTicketView extends GetView<CreateTicketController> {
  const CreateTicketView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6FAFA),
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.horizontalPage,
            12,
            AppSpacing.horizontalPage,
            28,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CustomBackButton(onPressed: controller.goBack),
                  Expanded(
                    child: Text(
                      'create_support_ticket'.tr,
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
              const SizedBox(height: 24),
              Text('category_label'.tr, style: AppTextStyles.fieldLabel()),
              const SizedBox(height: 8),
              _TicketTextField(controller: controller.categoryController),
              const SizedBox(height: 16),
              Text('subject_label'.tr, style: AppTextStyles.fieldLabel()),
              const SizedBox(height: 8),
              _TicketTextField(controller: controller.subjectController),
              const SizedBox(height: 16),
              Obx(
                () => Text(
                  'description_count'.trParams({
                    'count': '${controller.descriptionLength.value}',
                  }),
                  style: AppTextStyles.fieldLabel(),
                ),
              ),
              const SizedBox(height: 8),
              Container(
                decoration: BoxDecoration(
                  color: AppColors.surfaceWhite,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AppColors.inputBorder, width: 1.0),
                ),
                child: TextField(
                  controller: controller.descriptionController,
                  maxLines: 4,
                  maxLength: 500,
                  onChanged: controller.onDescriptionChanged,
                  style: AppTextStyles.inputText(color: AppColors.textSecondary),
                  decoration: const InputDecoration(
                    counterText: '',
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.all(14),
                  ),
                ),
              ),
              const SizedBox(height: 22),
              Obx(
                () => InkWell(
                  onTap: controller.toggleAttachScreenshot,
                  borderRadius: BorderRadius.circular(16),
                  child: CustomPaint(
                    painter: _DashedRectPainter(
                      color: controller.hasScreenshot.value
                          ? AppColors.tealAccent
                          : const Color(0xFF94A3B8),
                    ),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        vertical: 22,
                        horizontal: 16,
                      ),
                      child: Column(
                        children: [
                          SvgPicture.asset(
                            AppAssets.iconUploadCloud,
                            width: 42,
                            height: 34,
                          ),
                          const SizedBox(height: 10),
                          Text(
                            controller.hasScreenshot.value
                                ? 'screenshot_attached'.tr
                                : 'attach_screenshot'.tr,
                            style: AppTextStyles.fieldLabel().copyWith(
                              fontSize: 13.5,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'max_size_hint'.tr,
                            style: AppTextStyles.caption(
                              color: AppColors.textSecondary,
                              fontSize: 11.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 54),
              Obx(
                () => CustomButton.primary(
                  label: 'submit_ticket'.tr,
                  isLoading: controller.isSubmitting.value,
                  onPressed: controller.submitTicket,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TicketTextField extends StatelessWidget {
  const _TicketTextField({required this.controller});

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      decoration: BoxDecoration(
        color: AppColors.surfaceWhite,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.inputBorder, width: 1.0),
      ),
      child: TextField(
        controller: controller,
        style: AppTextStyles.inputText(color: AppColors.textSecondary),
        decoration: const InputDecoration(
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(horizontal: 14, vertical: 13),
          isDense: true,
        ),
      ),
    );
  }
}

class _DashedRectPainter extends CustomPainter {
  const _DashedRectPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final rrect = RRect.fromRectAndRadius(
      Offset.zero & size,
      const Radius.circular(16),
    );
    final path = Path()..addRRect(rrect);
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;

    const dashWidth = 6.0;
    const dashSpace = 4.0;
    for (final metric in path.computeMetrics()) {
      var distance = 0.0;
      while (distance < metric.length) {
        final next = (distance + dashWidth).clamp(0.0, metric.length);
        canvas.drawPath(metric.extractPath(distance, next), paint);
        distance += dashWidth + dashSpace;
      }
    }
  }

  @override
  bool shouldRepaint(covariant _DashedRectPainter oldDelegate) =>
      oldDelegate.color != color;
}
