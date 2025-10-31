import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';
import 'package:sworn_app/app/modules/clock_in_screen/controllers/clock_in_screen_controller.dart';
import 'package:sworn_app/app/modules/clock_in_screen/views/widgets/goal_card_widget.dart';
import 'package:sworn_app/core/themes/colors.dart';
import 'package:sworn_app/core/themes/images.dart';
import 'package:sworn_app/presentation/widgets/common_icon_text_row.dart';
import 'package:sworn_app/presentation/widgets/size_config.dart';

class GoalListSectionWidget extends GetView<ClockInScreenController> {
  final String title;
  final void Function(String title, String potId)? onTap;

  const GoalListSectionWidget({super.key,required this.title,this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: SizeConfig.getWidth(20), vertical: SizeConfig.getHeight(15)),
      height: SizeConfig.getHeight(412),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(10), color: AppColors.yellowLight),
      child: Column(
        children: [
          IconTextRow(
            iconPath: AppImages.targetIcon,
            iconColor: AppColors.black,
            iconSize: SizeConfig.getHeight(30),
            text:title,
            spacing: SizeConfig.getWidth(5),
            textStyle: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600, color: const Color(0xff1E1E1E)),
          ),
          SizedBox(height: SizeConfig.getHeight(18)),

          Expanded(
            child: Obx(
              () => ListView.separated(
                itemBuilder: (context, index) {
                  final goal = controller.pendingPotData[index];
                  return GestureDetector(
                    onTap: () {
                      onTap!(
                        goal.challenge?.title ?? '',
                        goal.potId ?? '',
                      );
                    },
                    child: GoalCardWidget(
                      title: goal.challenge?.title??'',
                      streak: '${goal.streak} day streak',
                      progress: goal.completionPercent??0.0,
                      progressText:'${goal.completionPercent?.toStringAsFixed(0)}% complete',
                      status: goal.taskStatus??'pending',
                      graceRemainingHours:  0,
                    ),
                  );
                },
                separatorBuilder: (context, index) => SizedBox(height: SizeConfig.getHeight(10)),
                itemCount: controller.pendingPotData.length,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
