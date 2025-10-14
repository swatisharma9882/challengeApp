import 'package:get/get.dart';

import '../controllers/create_pod_screen_controller.dart';

class CreatePodScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CreatePodScreenController>(
      () => CreatePodScreenController(),
    );
  }
}
