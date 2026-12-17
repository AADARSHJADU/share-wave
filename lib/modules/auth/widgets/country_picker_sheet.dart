import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app/core/constants/app_colors.dart';
import '../../../app/core/theme/app_text_styles.dart';
import '../../../app/custom_widgets/custom_widgets.dart';
import '../models/country_code_model.dart';

/// Shared bottom sheet for picking a country dialing code.
void showCountryCodePickerSheet({
  required BuildContext context,
  required CountryCodeModel currentCountry,
  required ValueChanged<CountryCodeModel> onSelected,
}) {
  FocusScope.of(context).unfocus();
  Get.bottomSheet(
    Container(
      decoration: const BoxDecoration(
        color: AppColors.surfaceWhite,
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
      ),
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.progressTrack,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'select_country_code'.tr,
              style: AppTextStyles.displayTitle(fontSize: 18),
            ),
            const SizedBox(height: 12),
            Flexible(
              child: ListView.separated(
                shrinkWrap: true,
                itemCount: CountryCodeModel.supportedCountries.length,
                separatorBuilder: (_, _) =>
                    const Divider(height: 1, color: AppColors.inputBorder),
                itemBuilder: (_, index) {
                  final country = CountryCodeModel.supportedCountries[index];
                  final isSelected = country.isoCode == currentCountry.isoCode;
                  return ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: country.useCameroonVector
                        ? const CameroonFlagIcon(width: 26, height: 18)
                        : Text(
                            country.flagEmoji,
                            style: const TextStyle(fontSize: 22),
                          ),
                    title: Text(
                      country.name,
                      style: AppTextStyles.inputText(),
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          country.dialCode,
                          style: AppTextStyles.countryCode(
                            color: isSelected
                                ? AppColors.textBrandTeal
                                : AppColors.textSecondary,
                          ),
                        ),
                        if (isSelected) ...[
                          const SizedBox(width: 8),
                          const Icon(
                            Icons.check_circle_rounded,
                            size: 18,
                            color: AppColors.tealAccent,
                          ),
                        ],
                      ],
                    ),
                    onTap: () {
                      onSelected(country);
                      Get.back();
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

/// Formats digits nicely for display alongside the country dial code.
String formatDisplayPhone(String dialCode, String rawDigits) {
  final clean = rawDigits.replaceAll(RegExp(r'\D'), '');
  if (clean.isEmpty) return '$dialCode 6XX XXX XXX';
  final buffer = StringBuffer('$dialCode ');
  for (var i = 0; i < clean.length; i++) {
    if (i > 0 && i % 3 == 0) buffer.write(' ');
    buffer.write(clean[i]);
  }
  return buffer.toString();
}
