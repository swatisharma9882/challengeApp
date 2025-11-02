import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:sworn_app/app/modules/clock_in_screen/views/widgets/goal_list_section_widget.dart';
import 'package:sworn_app/app/modules/clock_in_screen/views/widgets/upload_challenge_file_widget.dart';
import 'package:sworn_app/app/routes/app_pages.dart';
import 'package:sworn_app/core/themes/colors.dart';
import 'package:sworn_app/core/utils/app_logger.dart';
import 'package:sworn_app/generated/l10n.dart';
import 'package:sworn_app/presentation/widgets/common_layout.dart';
import 'package:sworn_app/presentation/widgets/size_config.dart';

import '../controllers/clock_in_screen_controller.dart';

class ClockInScreenView extends GetView<ClockInScreenController> {
  final bool? isFromCheckIn;
  final String? title;
  final String? potId;
  const ClockInScreenView({super.key, this.isFromCheckIn, this.title,this.potId});
  @override
  Widget build(BuildContext context) {
    final args = Get.arguments;

    final bool fromCheckIn = isFromCheckIn ?? args?['isFromCheckIn'] ?? true;
    final String? titleText = title ?? args?['title'];
    final String? id = potId ?? args?['potId'];
    AppLogger.instance.e(id);

    return CommonLayout(
      headerTitle: S.of(context).dailyCheckin,
      boldWords: [S.of(context).checkin],
      showBackButton: true,
        onBack: () {
          fromCheckIn?  Get.offAllNamed(
            Routes.BOTTOM_NAV_BAR_SCREEN,
            arguments: {'selectedIndex': 0},
          ):Get.back();
        },

        child: Padding(
        padding: EdgeInsets.symmetric(horizontal: SizeConfig.getWidth(20)),
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.only(left: SizeConfig.getWidth(40)),
              child: Text(
                S.of(context).trackYourProgressAndMaintainYourStreak,
                style: Theme.of(
                  context,
                ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w300, color: AppColors.white),
              ),
            ),

            SizedBox(height: SizeConfig.getHeight(18)),
            fromCheckIn ? GoalListSectionWidget(title: 'Select Goal to Update') : SizedBox.shrink(),
            fromCheckIn ? SizedBox(height: SizeConfig.getHeight(25)) : SizedBox.shrink(),
            UploadChallengeFileWidget(title: titleText??'',potId:id??'', isFromCheckIn: fromCheckIn,),
          ],
        ),
      ),
    );
  }
}
