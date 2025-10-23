import 'package:get/get.dart';
import 'package:sworn_app/app/modules/challenge_pot_screen/controllers/active_challenge_pot_controller.dart';
import 'package:sworn_app/domain/entities/mixins/explore_mixin/challenge_pots_mixin/challenge_pots_mixin.dart';

class ChallengePotScreenController extends GetxController with ChallengePotsMixin {
  //TODO: Implement ChallengePotScreenController

  final ActiveChallengePotController activeChallengePotController = Get.find();

  final count = 0.obs;
  @override
  void onInit() {
    activeChallengePotController.getActivePot();
    super.onInit();
  }

  @override
  void onReady() {
    activeChallengePotController.getActivePot();
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  void increment() => count.value++;
}
