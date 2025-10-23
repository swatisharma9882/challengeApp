import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class RouteManager {
  static final List<String> routeStack = [];

  static void navigateToNamed(String routeName) {
    routeStack.add(routeName);
    Get.toNamed(routeName);
  }

  static void replaceWithNamed(String routeName) {
    if (routeStack.isNotEmpty) routeStack.removeLast();
    routeStack.add(routeName);
    Get.offNamed(routeName);
  }

  static void navigateToWidget(Widget page) {
    print('page ${page.runtimeType.toString()}');
    routeStack.add(page.runtimeType.toString());
    print('routeStack $routeStack');
   Get.to(()=>page);
  }

  static void replaceWithWidget(Widget page) {
    if (routeStack.isNotEmpty) routeStack.removeLast();
    routeStack.add(page.runtimeType.toString());
    Get.off(() => page);
  }

  static void clearAndNavigateWidget(Widget page) {
    routeStack.clear();
    routeStack.add(page.runtimeType.toString());
    Get.offAll(() => page);
  }

  static void clearAndNavigateNamed(String routeName) {
    routeStack.clear();
    routeStack.add(routeName);
    Get.offAllNamed(routeName);
  }
}
