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

  @override
  void onInit() {
    super.onInit();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _fetchDataForTab(0);
    });
  }

  @override
  void onReady() {
    activeChallengePotController.getActivePot();
    super.onReady();
  }

  void onTabChanged(int index) {
    if (challengePodSelectedIndex.value == index) {
      _fetchDataForTab(index);
      return;
    }

    challengePodSelectedIndex.value = index;
    _fetchDataForTab(index);
  }

  void _fetchDataForTab(int index) {
    switch (index) {
      case 0:
        debugPrint("Fetching Active Challenge Pots...");
        activeChallengePotController.getActivePot();
        break;

      case 1:
        debugPrint("Fetching Available Challenge Pots...");
        availableChallengePotController.getAvailablePots();
        break;

      case 2:
        debugPrint("Fetching Completed Challenge Pots...");
        completedChallengePotController.getCompletedPots();
        break;
    }
  }

  bool get isLoading {
    switch (challengePodSelectedIndex.value) {
      case 0:
        return activeChallengePotController.isLoading.value;
      case 1:
        return availableChallengePotController.isLoading.value;
      case 2:
        return completedChallengePotController.isLoading.value;
      default:
        return false;
    }
  }
}

