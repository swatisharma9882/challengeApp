import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:sworn_app/app/modules/clock_in_screen/views/widgets/goal_list_section_widget.dart';
import 'package:sworn_app/app/modules/clock_in_screen/views/widgets/no_phone_hour_challenge_widget.dart';
import 'package:sworn_app/core/themes/colors.dart';
import 'package:sworn_app/generated/l10n.dart';
import 'package:sworn_app/presentation/widgets/common_layout.dart';
import 'package:sworn_app/presentation/widgets/size_config.dart';

import '../controllers/clock_in_screen_controller.dart';

class ClockInScreenView extends GetView<ClockInScreenController> {
  const ClockInScreenView({super.key});
  @override
  Widget build(BuildContext context) {
    return CommonLayout(
      headerTitle: S.of(context).dailyCheckin,
      boldWords: [S.of(context).checkin],
        showBackButton:false,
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
            GoalListSectionWidget(title: 'Select Goal to Update'),
            SizedBox(height: SizeConfig.getHeight(25)),
            NoPhoneHourChallengeWidget(),
          ],
        ),
      ),
    );
  }
}
