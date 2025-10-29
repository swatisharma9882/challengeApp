import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';
import 'package:sworn_app/app/modules/clock_in_screen/views/widgets/goal_list_section_widget.dart';
import 'package:sworn_app/app/modules/profile_screen/controllers/profile_screen_controller.dart';
import 'package:sworn_app/core/themes/colors.dart';
import 'package:sworn_app/core/themes/images.dart';
import 'package:sworn_app/presentation/widgets/size_config.dart';

class ProfileHistoryWidget extends GetView<ProfileScreenController> {
  const ProfileHistoryWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0,vertical: 20.0),
      child: Column(
        children: [
          GoalListSectionWidget(title: 'Goal History'),

          Padding(
            padding: EdgeInsets.symmetric(horizontal: SizeConfig.getWidth(10),vertical: SizeConfig.getHeight(20)),
            child: Row(
              children: [
                SvgPicture.asset(AppImages.calenderIcon),
                SizedBox(width: SizeConfig.getWidth(10),),
                Text('Recent Activity', style: Theme.of(context).textTheme.labelLarge),
              ],
            ),
          ),
          ListView.separated(physics: NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            padding: EdgeInsets.only(left:SizeConfig.getWidth(40),right:SizeConfig.getWidth(10)),
            itemBuilder: (e, index) {
              return Row(
crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                RichText(
                  text: TextSpan(
                    text: '01/01/2024\n',
                    style: Theme.of(context).textTheme.labelMedium?.copyWith(fontWeight: FontWeight.w700,color: AppColors.white),
                    children: [
                      TextSpan(
                        text: '10,000 Steps Daily',
                        style: Theme.of(context).textTheme.labelMedium?.copyWith(fontWeight: FontWeight.w300,color: AppColors.white),
                      ),
                    ],
                  ),
                ),
Spacer(),
                SvgPicture.asset(AppImages.streakIcon),
                SizedBox(width: SizeConfig.getWidth(5),),
                Text('4',style: Theme.of(context).textTheme.labelMedium?.copyWith(color: AppColors.white),),
              ],);
            },
            separatorBuilder: (e, index) {
              return SizedBox(height: SizeConfig.getHeight(10));
            },
            itemCount: 10,
          ),
        ],
      ),
    );
  }
}
