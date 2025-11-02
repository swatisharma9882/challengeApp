import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:get/get.dart';
import 'package:sworn_app/app/modules/profile_screen/views/widgets/profile_badges_widget.dart';
import 'package:sworn_app/app/modules/profile_screen/views/widgets/profile_history_widget.dart';
import 'package:sworn_app/app/modules/profile_screen/views/widgets/profile_overview_widget.dart';
import 'package:sworn_app/app/routes/app_pages.dart';
import 'package:sworn_app/core/themes/images.dart';
import 'package:sworn_app/generated/l10n.dart';
import 'package:sworn_app/presentation/widgets/comman_tab_selector.dart';
import 'package:sworn_app/presentation/widgets/custom_header.dart';
import 'package:sworn_app/presentation/widgets/size_config.dart';

import '../controllers/profile_screen_controller.dart';
import 'widgets/profile_header.dart';

class ProfileScreenView extends GetView<ProfileScreenController> {
  const ProfileScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            CustomHeader(title: S.of(context).profile,showBackButton:true, onBack: () {
              Get.offAllNamed(
                Routes.BOTTOM_NAV_BAR_SCREEN,
                arguments: {'selectedIndex': 0},
              );
            }, ),
            SizedBox(height: SizeConfig.getHeight(10)),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: SizeConfig.getWidth(20)),
              child: ProfileHeader(
                name: "Alex Chan",
                rankAndPoints: "Rank #23 • 2450 points",
                profileImage: null,
                actions: [
                  SvgPicture.asset(
                    AppImages.walletIcon,
                    height: SizeConfig.getHeight(22),
                    width: SizeConfig.getWidth(22),
                  ),
                  SizedBox(width: SizeConfig.getWidth(20)),
                  GestureDetector(
                    onTap: (){
                      controller.logout();
                    },
                    child: SvgPicture.asset(
                      AppImages.settingIcon,
                      height: SizeConfig.getHeight(24),
                      width: SizeConfig.getWidth(24),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: SizeConfig.getHeight(30)),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: SizeConfig.getWidth(20)),
              child: CustomTabSelector(
                selectedIndex: controller.selectedTab,
                tabs: controller.profileTabs,
                verticalPadding: SizeConfig.getHeight(8),
                horizontalPadding: SizeConfig.getWidth(16),
                showIcon: false,
              ),
            ),

            SizedBox(height: SizeConfig.getHeight(20)),
            Obx(() {
              switch (controller.selectedTab.value) {
                case 0:
                  return ProfileOverviewWidget();
                case 1:
                  return ProfileBadgesWidget();
                case 2:
                  return ProfileHistoryWidget();
                default:
                  return SizedBox.shrink();
              }
            }),
            Image.asset(AppImages.bottomImage),
            SizedBox(height: SizeConfig.getHeight(25)),
          ],
        ),
      ),
    );
  }
}
