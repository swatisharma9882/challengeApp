import 'package:get/get.dart';
import 'package:sworn_app/app/modules/clock_in_screen/controllers/clock_in_screen_controller.dart';
import 'package:sworn_app/app/modules/explore_screen/controllers/explore_screen_controller.dart';
import 'package:sworn_app/app/modules/home_screen/controllers/home_screen_controller.dart';
import 'package:sworn_app/app/modules/profile_screen/controllers/profile_screen_controller.dart';

import '../controllers/bottom_nav_bar_screen_controller.dart';

class BottomNavBarScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<BottomNavBarScreenController>(
      () => BottomNavBarScreenController(),
    );
    Get.lazyPut<HomeScreenController>(
      () => HomeScreenController(),
    );  Get.lazyPut<ProfileScreenController>(
      () => ProfileScreenController(),
    );  Get.lazyPut<ClockInScreenController>(
      () => ClockInScreenController(),
    );  Get.lazyPut<ExploreScreenController>(
      () => ExploreScreenController(),
    );


  }
}
