import 'package:get/get.dart';
import '../controllers/posting_declaration_controller.dart';

class PostingDeclarationBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PostingDeclarationController>(
      () => PostingDeclarationController(),
    );
  }
}
