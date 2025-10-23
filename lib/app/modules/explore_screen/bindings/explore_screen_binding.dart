import 'package:get/get.dart';
import 'package:sworn_app/app/modules/challenge_pot_screen/controllers/active_challenge_pot_controller.dart';

import '../controllers/explore_screen_controller.dart';

class ExploreScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ExploreScreenController>(
      () => ExploreScreenController(),
    );


  }
}
