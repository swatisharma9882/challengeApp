import 'package:get/get.dart';
import 'package:sworn_app/app/modules/clock_in_screen/views/clock_in_screen_view.dart';
import 'package:sworn_app/app/modules/explore_screen/views/explore_screen_view.dart';
import 'package:sworn_app/app/modules/home_screen/views/home_screen_view.dart';
import 'package:sworn_app/app/modules/profile_screen/views/profile_screen_view.dart';

class BottomNavBarScreenController extends GetxController {
  var selectedIndex = 0.obs;

  final List<dynamic> pages = [HomeScreenView(), ClockInScreenView(), ExploreScreenView(), ProfileScreenView()];

  void changeIndex(int index) {
    selectedIndex.value = index;
  }
}
