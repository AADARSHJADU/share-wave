import 'package:get/get.dart';
import '../models/policy_document_model.dart';

class PolicyDetailController extends GetxController {
  late final PolicyDocumentModel document;

  @override
  void onInit() {
    super.onInit();
    final rawArg = Get.arguments;
    final type = rawArg is PolicyDocumentType
        ? rawArg
        : PolicyDocumentType.terms;
    document = PolicyDocumentModel.forType(type);
  }

  void goBack() {
    Get.back();
  }
}
