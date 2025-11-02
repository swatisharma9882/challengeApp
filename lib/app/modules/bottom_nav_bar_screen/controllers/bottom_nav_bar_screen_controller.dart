import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sworn_app/app/routes/app_pages.dart';

class BottomNavBarScreenController extends GetxController {
  var selectedIndex = 0.obs;
  late PageController pageController;

  @override
  void onInit() {
    super.onInit();

    final args = Get.arguments;
    if (args != null && args['selectedIndex'] != null) {
      selectedIndex.value = args['selectedIndex'];
    }

    pageController = PageController(initialPage: selectedIndex.value);
  }

  void changeIndex(int index, {bool fromPageView = false}) {
    // if (selectedIndex.value == index) {
    //   _refreshCurrentPage(index);
    //   return;
    // }

    selectedIndex.value = index;

    if (!fromPageView) {
      pageController.jumpToPage(index);
    }

    _onPageChanged(index);
  }

  void _onPageChanged(int index) {
    switch (index) {
      case 0:
        print("Switched to Home screen");
        break;
      case 1:
        print("Switched to Clock-In screen");
        break;
      case 2:
        print("Switched to Explore screen");
        break;
      case 3:
        print("Switched to Profile screen");
        break;
    }
  }

  // void _refreshCurrentPage(int index) {
  //   switch (index) {
  //     case 0:
  //       print("Refresh Home API");
  //       break;
  //     case 1:
  //       print("Refresh Clock-In API");
  //       break;
  //     case 2:
  //       print("Refresh Explore API");
  //       break;
  //     case 3:
  //       print("Refresh Profile API");
  //       break;
  //   }
  // }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}





