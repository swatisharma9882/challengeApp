import 'package:get/get.dart';

import '../controllers/pot_payment_screen_controller.dart';

class PotPaymentScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PotPaymentScreenController>(
      () => PotPaymentScreenController(),
    );
  }
}
