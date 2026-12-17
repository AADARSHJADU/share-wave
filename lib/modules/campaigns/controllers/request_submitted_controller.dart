import 'package:get/get.dart';
import '../../home/controllers/home_controller.dart';
import '../models/campaign_model.dart';

class RequestSubmittedController extends GetxController {
  late final CampaignModel campaign;
  late final PlacementRequestModel request;

  @override
  void onInit() {
    super.onInit();
    final raw = Get.arguments;
    if (raw is Map<String, dynamic>) {
      campaign = raw['campaign'] as CampaignModel? ??
          CampaignModel.sampleCampaigns.first;
      request = raw['request'] as PlacementRequestModel? ??
          PlacementRequestModel.sampleRequests.first;
    } else {
      campaign = CampaignModel.sampleCampaigns.first;
      request = PlacementRequestModel.sampleRequests.first;
    }
  }

  void goBack() {
    Get.back();
  }

  void viewMyRequest() {
    Get.find<HomeController>().switchTab(2);
    Get.back();
  }

  void backToCampaigns() {
    Get.find<HomeController>().switchTab(1);
    Get.back();
  }
}
