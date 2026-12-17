import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../core/constants/app_colors.dart';
import '../core/constants/app_spacing.dart';
import '../core/theme/app_text_styles.dart';
import 'cameroon_flag_icon.dart';

/// Shared mobile phone input field with country-code selector and divider,
/// used across Login and Create Account screens.
class CustomPhoneField extends StatelessWidget {
  const CustomPhoneField({
    super.key,
    required this.controller,
    required this.focusNode,
    required this.dialCode,
    required this.flagEmoji,
    required this.useCameroonVector,
    required this.hintText,
    required this.onCountryTap,
    this.hasError = false,
    this.onChanged,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final String dialCode;
  final String flagEmoji;
  final bool useCameroonVector;
  final String hintText;
  final bool hasError;
  final VoidCallback onCountryTap;
  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 54,
      decoration: BoxDecoration(
        color: AppColors.surfaceWhite,
        borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
        border: Border.all(
          color: hasError ? AppColors.errorRed : AppColors.inputBorder,
          width: 1.1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.035),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          InkWell(
            onTap: onCountryTap,
            borderRadius: const BorderRadius.horizontal(
              left: Radius.circular(AppSpacing.cardRadius),
            ),
            child: Padding(
              padding: const EdgeInsets.only(left: 14, right: 10),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (useCameroonVector)
                    const CameroonFlagIcon(width: 21, height: 14)
                  else
                    Text(flagEmoji, style: const TextStyle(fontSize: 18)),
                  const SizedBox(width: 8),
                  Text(dialCode, style: AppTextStyles.countryCode()),
                  const SizedBox(width: 4),
                  const Icon(
                    Icons.keyboard_arrow_down_rounded,
                    size: 19,
                    color: AppColors.textPrimary,
                  ),
                ],
              ),
            ),
          ),
          Container(
            width: 1,
            height: 22,
            color: AppColors.divider,
          ),
          Expanded(
            child: TextField(
              controller: controller,
              focusNode: focusNode,
              keyboardType: TextInputType.phone,
              textInputAction: TextInputAction.done,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(12),
              ],
              onChanged: onChanged,
              style: AppTextStyles.inputText(),
              decoration: InputDecoration(
                hintText: hintText,
                hintStyle: AppTextStyles.inputHint(),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 15,
                ),
                isDense: true,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
