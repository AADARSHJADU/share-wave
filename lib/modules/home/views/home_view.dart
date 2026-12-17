import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app/custom_widgets/custom_widgets.dart';
import '../../campaigns/views/discover_campaigns_tab.dart';
import '../../campaigns/views/my_requests_tab.dart';
import '../controllers/home_controller.dart';
import 'tabs/earnings_tab.dart';
import 'tabs/home_dashboard_tab.dart';
import 'tabs/profile_tab.dart';

/// Main promoter shell hosting the 5 bottom-navigation tabs.
class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(
        () => IndexedStack(
          index: controller.currentTabIndex.value,
          children: const [
            HomeDashboardTab(),
            DiscoverCampaignsTab(),
            MyRequestsTab(),
            EarningsTab(),
            ProfileTab(),
          ],
        ),
      ),
      bottomNavigationBar: Obx(
        () => CustomBottomNavBar(
          currentIndex: controller.currentTabIndex.value,
          onTap: controller.switchTab,
        ),
      ),
    );
  }
}
