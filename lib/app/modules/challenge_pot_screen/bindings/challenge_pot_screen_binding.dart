import 'package:get/get.dart';
import 'package:sworn_app/app/modules/challenge_pot_screen/controllers/active_challenge_pot_controller.dart';
import 'package:sworn_app/app/modules/challenge_pot_screen/controllers/available_challenge_pot_controller.dart';
import 'package:sworn_app/app/modules/challenge_pot_screen/controllers/completed_challenge_pot_controller.dart';

import '../controllers/challenge_pot_screen_controller.dart';

class ChallengePotScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ChallengePotScreenController>(
      () => ChallengePotScreenController(),
    );

    Get.lazyPut<ActiveChallengePotController>(
          () => ActiveChallengePotController(),
    );

    Get.lazyPut<AvailableChallengePotController>(
          () => AvailableChallengePotController(),
    );
    Get.lazyPut<CompletedChallengePotController>(
          () => CompletedChallengePotController(),
    );
  }
}
