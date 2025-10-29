import 'package:get/get.dart';
import '../controllers/bottom_nav_bar_screen_controller.dart';

class BottomNavBarScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<BottomNavBarScreenController>(
      () => BottomNavBarScreenController(),
    );



  }
}
