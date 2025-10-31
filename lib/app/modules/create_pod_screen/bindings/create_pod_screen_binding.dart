import 'package:get/get.dart';

import '../controllers/create_pod_screen_controller.dart';

class CreatePotScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CreatePodScreenController>(
      () => CreatePodScreenController(),
    );
  }
}
