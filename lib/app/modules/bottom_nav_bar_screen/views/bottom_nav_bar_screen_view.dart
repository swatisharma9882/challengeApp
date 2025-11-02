import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:sworn_app/app/modules/clock_in_screen/views/clock_in_screen_view.dart';
import 'package:sworn_app/app/modules/explore_screen/views/explore_screen_view.dart';
import 'package:sworn_app/app/modules/home_screen/views/home_screen_view.dart';
import 'package:sworn_app/app/modules/profile_screen/views/profile_screen_view.dart';
import 'package:sworn_app/core/themes/colors.dart';
import 'package:sworn_app/core/themes/images.dart';
import 'package:sworn_app/generated/l10n.dart';
import 'package:sworn_app/presentation/widgets/gradient_text.dart';
import 'package:sworn_app/presentation/widgets/size_config.dart';

import '../controllers/bottom_nav_bar_screen_controller.dart';
class BottomNavBarScreenView extends GetView<BottomNavBarScreenController> {
  const BottomNavBarScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: PageView(
        controller: controller.pageController,
        onPageChanged: (index) => controller.changeIndex(index, fromPageView: true),
        children: const [
          HomeScreenView(),
          ClockInScreenView(),
          ExploreScreenView(),
          ProfileScreenView(),
        ],
      ),
      bottomNavigationBar: _buildBottomNav(context),
    );
  }

  Widget _buildBottomNav(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xff1D1F24),
        border: Border(top: BorderSide(color: Colors.black, width: 1)),
      ),
      child: Stack(
        children: [
          Obx(
                () => Positioned(
              top: 0,
              left: _getIndicatorPosition(),
              child: Container(
                width: _getIndicatorWidth(),
                height: 1,
                decoration: BoxDecoration(
                  gradient: AppColors.textGradient,
                  borderRadius: BorderRadius.circular(1.5),
                ),
              ),
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: SizeConfig.getHeight(25)),
            child: Obx(
                  () => Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildTab(context, 0, AppImages.selectedHomeIcon, AppImages.unselectedHomeIcon, S.of(context).home),
                  _buildTab(context, 1, AppImages.selectedClockIcon, AppImages.unselectedClockIcon, S.of(context).clockin),
                  _buildTab(context, 2, AppImages.selectedExploreIcon, AppImages.unselectedExploreIcon, S.of(context).explore),
                  _buildTab(context, 3, AppImages.selectedProfileIcon, AppImages.unselectedProfileIcon, S.of(context).profile),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTab(BuildContext context, int index, String iconSelected, String iconUnselected, String label) {
    final controller = Get.find<BottomNavBarScreenController>();

    return GestureDetector(
      onTap: () => controller.changeIndex(index),
      child: Row(
        children: [
          SvgPicture.asset(
            controller.selectedIndex.value == index ? iconSelected : iconUnselected,
            height: SizeConfig.getHeight(24),
            width: SizeConfig.getWidth(24),
          ),
          if (controller.selectedIndex.value == index) ...[
            SizedBox(width: SizeConfig.getWidth(5)),
            GradientText(
              label,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(fontWeight: FontWeight.w500),
              gradient: AppColors.textGradient,
            ),
          ],
        ],
      ),
    );
  }

  double _getIndicatorPosition() {
    final screenWidth = SizeConfig.screenWidth;
    const padding = 16.0;
    final availableWidth = screenWidth - padding;
    final tabWidth = availableWidth / 4;
    final selectedIndex = controller.selectedIndex.value;
    final tabCenter = 10 + (tabWidth * selectedIndex) + (tabWidth / 2);
    return tabCenter - (_getIndicatorWidth() / 2);
  }

  double _getIndicatorWidth() {
    switch (controller.selectedIndex.value) {
      case 0:
        return SizeConfig.getWidth(90);
      case 1:
      case 2:
        return SizeConfig.getWidth(105);
      case 3:
        return SizeConfig.getWidth(95);
      default:
        return SizeConfig.getWidth(90);
    }
  }
}

