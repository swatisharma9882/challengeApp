import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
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
      body: Obx(() => IndexedStack(
        index: controller.selectedIndex.value,
        children: controller.pages,
      )),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Color(0xff1D1F24),
          border: Border(top: BorderSide(color: AppColors.black, width: 1)),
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
                    buildTab(
                      context: context,
                      index: 0,
                      iconSelected: AppImages.selectedHomeIcon,
                      iconUnselected: AppImages.unselectedHomeIcon,
                      label: S.of(context).home,
                    ),
                    buildTab(
                      context: context,
                      index: 1,
                      iconSelected: AppImages.selectedClockIcon,
                      iconUnselected: AppImages.unselectedClockIcon,
                      label: S.of(context).clockin,
                    ),
                    buildTab(
                      context: context,
                      index: 2,
                      iconSelected: AppImages.selectedExploreIcon,
                      iconUnselected: AppImages.unselectedExploreIcon,
                      label: S.of(context).explore,
                    ),
                    buildTab(
                      context: context,
                      index: 3,
                      iconSelected: AppImages.selectedProfileIcon,
                      iconUnselected: AppImages.unselectedProfileIcon,
                      label: S.of(context).profile,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }



  Widget buildTab({
    required BuildContext context,
    required int index,
    required String iconSelected,
    required String iconUnselected,
    required String label,
  }) {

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
    final padding = 16;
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
        return SizeConfig.getWidth(105);
      case 2:
        return SizeConfig.getWidth(105);
      case 3:
        return SizeConfig.getWidth(95);
      default:
        return SizeConfig.getWidth(90);
    }
  }
}
