import 'package:get/get.dart';

import '../controllers/clock_in_screen_controller.dart';

class ClockInScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ClockInScreenController>(
      () => ClockInScreenController(),
    );
  }
}
