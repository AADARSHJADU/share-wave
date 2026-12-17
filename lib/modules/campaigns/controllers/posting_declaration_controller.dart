import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import '../../../app/core/constants/app_assets.dart';
import '../../../app/core/constants/app_colors.dart';
import '../../../app/core/theme/app_text_styles.dart';
import '../../../app/custom_widgets/custom_widgets.dart';
import '../../home/controllers/home_controller.dart';
import '../models/campaign_model.dart';

class PostingDeclarationController extends GetxController {
  late final PlacementRequestModel request;

  @override
  void onInit() {
    super.onInit();
    final raw = Get.arguments;
    request = raw is PlacementRequestModel
        ? raw
        : PlacementRequestModel.sampleRequests[1];
  }

  void goBack() {
    Get.back();
  }

  Future<void> copyText(String text, String label) async {
    await Clipboard.setData(ClipboardData(text: text));
    Get.snackbar(
      'Copied',
      '$label copied to clipboard.',
      snackPosition: SnackPosition.TOP,
      backgroundColor: AppColors.tealDark,
      colorText: Colors.white,
      margin: const EdgeInsets.all(16),
      borderRadius: 12,
    );
  }

  void onDownloadAsset() {
    Get.snackbar(
      'Asset Downloaded',
      'Watermarked campaign media (${request.claimReference}) saved for posting.',
      snackPosition: SnackPosition.TOP,
      backgroundColor: AppColors.tealDark,
      colorText: Colors.white,
      margin: const EdgeInsets.all(16),
      borderRadius: 12,
    );
  }

  void onShareToWhatsApp() {
    Get.snackbar(
      'Share to WhatsApp',
      'Opening WhatsApp share sheet with watermarked creative & tracking link.',
      snackPosition: SnackPosition.TOP,
      backgroundColor: AppColors.tealDark,
      colorText: Colors.white,
      margin: const EdgeInsets.all(16),
      borderRadius: 12,
    );
  }

  void showDeclarationDialog() {
    Get.dialog(
      _ConfirmPostedDialog(
        request: request,
        onGoBack: () => Get.back(),
        onConfirmPosted: _confirmHavePosted,
      ),
      barrierColor: Colors.black.withValues(alpha: 0.65),
    );
  }

  void _confirmHavePosted() {
    final homeController = Get.find<HomeController>();
    homeController.markRequestDeclaredPosted(request);

    Get.back(); // Close dialog
    Get.back(); // Back from Posting Declaration
    Get.back(); // Back from Approved to Post -> Placements / Home
    Get.snackbar(
      'Posting Declared',
      'Your 24-hour evidence submission window has started for ${request.claimReference}.',
      snackPosition: SnackPosition.TOP,
      backgroundColor: const Color(0xFF15803D),
      colorText: Colors.white,
      margin: const EdgeInsets.all(16),
      borderRadius: 12,
    );
  }
}

class _ConfirmPostedDialog extends StatelessWidget {
  const _ConfirmPostedDialog({
    required this.request,
    required this.onGoBack,
    required this.onConfirmPosted,
  });

  final PlacementRequestModel request;
  final VoidCallback onGoBack;
  final VoidCallback onConfirmPosted;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: AppColors.surfaceWhite,
      insetPadding: const EdgeInsets.symmetric(horizontal: 20),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 22, 20, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CampaignArtworkCard(
              artwork: request.artwork,
              width: 88,
              height: 88,
              borderRadius: 16,
            ),
            const SizedBox(height: 10),
            Text(
              request.campaignTitle,
              textAlign: TextAlign.center,
              style: AppTextStyles.caption(
                color: AppColors.tealDark,
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'have_you_posted_title'.tr,
              textAlign: TextAlign.center,
              style: AppTextStyles.displayTitle(
                color: AppColors.textPrimary,
                fontSize: 20,
                height: 1.2,
              ),
            ),
            const SizedBox(height: 14),
            const Divider(height: 1, color: AppColors.inputBorder),
            const SizedBox(height: 12),
            _DialogMetaRow(
              leading: const Icon(
                Icons.confirmation_number_outlined,
                size: 16,
                color: AppColors.tealAccent,
              ),
              label: 'Claim reference',
              value: request.claimReference,
            ),
            const Divider(height: 16, color: AppColors.inputBorder),
            _DialogMetaRow(
              leading: SvgPicture.asset(
                AppAssets.iconCampaignCode,
                width: 15,
                height: 15,
              ),
              label: 'Campaign code',
              value: request.campaignCode,
            ),
            const Divider(height: 16, color: AppColors.inputBorder),
            _DialogMetaRow(
              leading: SvgPicture.asset(
                AppAssets.iconCalendar,
                width: 15,
                height: 15,
              ),
              label: 'Posting time',
              value: 'Today, 12:05 PM',
            ),
            const SizedBox(height: 14),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Your deadlines',
                style: AppTextStyles.fieldLabel().copyWith(fontSize: 13.5),
              ),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF8E6),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: const Color(0xFFE0B85A),
                  width: 0.9,
                ),
              ),
              child: Column(
                children: [
                  _DialogMetaRow(
                    leading: SvgPicture.asset(
                      AppAssets.iconTimerAmber,
                      width: 14,
                      height: 14,
                    ),
                    label: 'Posting deadline',
                    value: 'Met (12:20 PM)',
                  ),
                  const SizedBox(height: 8),
                  _DialogMetaRow(
                    leading: SvgPicture.asset(
                      AppAssets.iconCalendarAmber,
                      width: 14,
                      height: 14,
                    ),
                    label: 'Evidence deadline',
                    value: '18 Nov 2026, 12:05 PM',
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: onGoBack,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.tealDark,
                      side: const BorderSide(
                        color: AppColors.tealDark,
                        width: 1.1,
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(24),
                      ),
                    ),
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.arrow_back_rounded, size: 16),
                          const SizedBox(width: 6),
                          Text(
                            'go_back'.tr,
                            style: AppTextStyles.buttonLabel(
                              color: AppColors.tealDark,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    onPressed: onConfirmPosted,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.tealDark,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(24),
                      ),
                    ),
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        'yes_i_have_posted'.tr,
                        style: AppTextStyles.buttonLabel(
                          color: Colors.white,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _DialogMetaRow extends StatelessWidget {
  const _DialogMetaRow({
    required this.leading,
    required this.label,
    required this.value,
  });

  final Widget leading;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        leading,
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.caption(
              color: AppColors.textPrimary,
              fontSize: 12,
            ),
          ),
        ),
        const SizedBox(width: 6),
        Text(
          value,
          style: AppTextStyles.caption(
            color: AppColors.textSecondary,
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
