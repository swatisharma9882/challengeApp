import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sworn_app/app/routes/app_pages.dart';

class BottomNavBarScreenController extends GetxController {
  var selectedIndex = 0.obs;

  void changeIndex(int index) {
    selectedIndex.value = index;

    switch (index) {
      case 0:
        Get.toNamed(Routes.HOME_SCREEN);
        break;
      case 1:
        Get.toNamed(Routes.CLOCK_IN_SCREEN);
        break;
      case 2:
        Get.toNamed(Routes.EXPLORE_SCREEN);
        break;
      case 3:
        Get.toNamed(Routes.PROFILE_SCREEN);
        break;
    }
  }
}



