import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import '../core/constants/app_assets.dart';
import '../core/constants/app_colors.dart';
import '../core/theme/app_text_styles.dart';

/// Persistent dark-teal bottom navigation bar using the custom SVG icons
/// from `assets/icons/` with bilingual `.tr` labels.
class CustomBottomNavBar extends StatelessWidget {
  const CustomBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;

  static const List<_NavTabItem> _tabs = [
    _NavTabItem(labelKey: 'nav_home', svgAsset: AppAssets.navHome),
    _NavTabItem(labelKey: 'nav_campaigns', svgAsset: AppAssets.navCampaigns),
    _NavTabItem(labelKey: 'nav_placements', svgAsset: AppAssets.navPlacements),
    _NavTabItem(labelKey: 'nav_earnings', svgAsset: AppAssets.navEarnings),
    _NavTabItem(labelKey: 'nav_profile', svgAsset: AppAssets.navProfile),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.tealDark,
        boxShadow: [
          BoxShadow(
            color: Color(0x26023638),
            blurRadius: 12,
            offset: Offset(0, -3),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 68,
          child: Row(
            children: List.generate(_tabs.length, (index) {
              final tab = _tabs[index];
              final isSelected = index == currentIndex;
              return Expanded(
                child: InkWell(
                  onTap: () => onTap(index),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 180),
                        width: 40,
                        height: 34,
                        decoration: BoxDecoration(
                          color: isSelected
                              ? AppColors.surfaceWhite
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(11),
                        ),
                        child: Center(
                          child: SvgPicture.asset(
                            tab.svgAsset,
                            width: 20,
                            height: 20,
                            colorFilter: ColorFilter.mode(
                              isSelected
                                  ? AppColors.tealDark
                                  : const Color(0xFFF5F5F5),
                              BlendMode.srcIn,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        tab.labelKey.tr,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.caption(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight:
                              isSelected ? FontWeight.w700 : FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}

class _NavTabItem {
  const _NavTabItem({
    required this.labelKey,
    required this.svgAsset,
  });

  final String labelKey;
  final String svgAsset;
}
