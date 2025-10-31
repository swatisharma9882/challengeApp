import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sworn_app/app/modules/challenge_pot_screen/controllers/active_challenge_pot_controller.dart';
import 'package:sworn_app/app/modules/challenge_pot_screen/controllers/available_challenge_pot_controller.dart';
import 'package:sworn_app/app/modules/challenge_pot_screen/controllers/completed_challenge_pot_controller.dart';

class ChallengePotScreenController extends GetxController {
  var challengePodSelectedIndex = 0.obs;

  final List<Map<String, String>> challengePodTabs = [
    {'title': 'Active'},
    {'title': 'Available'},
    {'title': 'Completed'},
  ];

  final ActiveChallengePotController activeChallengePotController = Get.find();
  final AvailableChallengePotController availableChallengePotController = Get.find();
  final CompletedChallengePotController completedChallengePotController = Get.find();

  final count = 0.obs;
  @override
  void onInit() {
    super.onInit();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      activeChallengePotController.getActivePot();
    });
  }

  @override
  void onReady() {
    activeChallengePotController.getActivePot();
    super.onReady();
  }
}
