import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:sworn_app/app/modules/profile_screen/controllers/profile_screen_controller.dart';
import 'package:sworn_app/core/themes/colors.dart';
import 'package:sworn_app/core/themes/images.dart';
import 'package:sworn_app/generated/l10n.dart';
import 'package:sworn_app/presentation/widgets/custom_elevated_button.dart';
import 'package:sworn_app/presentation/widgets/gradient_progress_indicator_widget.dart';
import 'package:sworn_app/presentation/widgets/size_config.dart';

class ProfileOverviewWidget extends GetView<ProfileScreenController> {
  const ProfileOverviewWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: SizeConfig.getWidth(20),vertical: SizeConfig.getHeight(20)),
      child: Column(
        children: [
          Container(
            height: SizeConfig.getHeight(247),
            padding: EdgeInsets.symmetric(horizontal: SizeConfig.getWidth(20),vertical: SizeConfig.getHeight(22)),
            decoration: BoxDecoration(color: AppColors.yellowLight, borderRadius: BorderRadius.circular(15)),
            child: GridView.count(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              childAspectRatio: 1.8,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              children: [
                _buildStatCard('7', S.of(context).currentStreak, Color(0xff0000B1), context),
                _buildStatCard('45', S.of(context).longestStreak, Color(0xffCA00B3), context),
                _buildStatCard('8', S.of(context).goalsCompleted, Color(0xffFF4520), context),
                _buildStatCard('127', S.of(context).daysActive, Color(0xff00C24A), context),
              ],
            ),
          ),
          SizedBox(height: SizeConfig.getHeight(20)),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(S.of(context).currentGoal, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
              CustomElevatedButton(
                text: S.of(context).addGoal,
                onPressed: () {},
                icon: Icons.add,
                gradient: AppColors.buttonGradient,
              ),
            ],
          ),
          SizedBox(height: SizeConfig.getHeight(20)),
          _buildGoalCard('10,000 Steps daily', '7 ${S.of(context).DayStreak}', 0.64, S.of(context).Complete, context),
          SizedBox(height: 12),
          _buildGoalCard('Read 30 minutes', '5 ${S.of(context).DayStreak}', 0.22, '22% S.of(context).Complete', context),
          SizedBox(height: SizeConfig.getHeight(20)),
          Container(
            padding: EdgeInsets.symmetric(horizontal: SizeConfig.getWidth(20), vertical: SizeConfig.getHeight(15)),
            decoration: BoxDecoration(
              color: Colors.transparent,
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: Color(0xff707070), width: 1),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Image.asset(AppImages.targetIcon, height: SizeConfig.getHeight(30), width: SizeConfig.getWidth(30)),
                    Text(
                      S.of(context).recentBadges,
                      style: Theme.of(
                        context,
                      ).textTheme.bodyLarge?.copyWith(color: AppColors.white, fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
                GridView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 2.5,
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                  ),
                  itemCount: 4,
                  itemBuilder: (context, index) {
                    final badges = [
                      {"title": "10,000 Steps", "button": "Common"},
                      {"title": "20,000 Steps", "button": "Rare"},
                      {"title": "30,000 Steps", "button": "Common"},
                      {"title": "40,000 Steps", "button": "Common"},
                    ];
                    return Row(
                      children: [
                        Image.asset(
                          AppImages.badgesIcon,
                          height: SizeConfig.getHeight(53),
                          width: SizeConfig.getWidth(54),
                        ),
                        const SizedBox(width: 6),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              badges[index]["title"]!,
                              style: Theme.of(context).textTheme.labelMedium?.copyWith(fontWeight: FontWeight.w400,color: AppColors.white)
                            ),
                            SizedBox(height: 2),
                            badges[index]["button"]=="Rare"  ? CustomElevatedButton(
                              width: SizeConfig.getWidth(84),
                              height: SizeConfig.getHeight(25),
                              padding:EdgeInsets.symmetric(horizontal: 5),
                              text: badges[index]["button"]!,
                              onPressed: () {},
                              textStyle: Theme.of(context).textTheme.labelSmall?.copyWith(color: AppColors.white,fontWeight: FontWeight.w600),
                            ):CustomElevatedButton(
                              width: SizeConfig.getWidth(84),
                              height: SizeConfig.getHeight(25),
                              padding:EdgeInsets.symmetric(horizontal: 5),
                              borderColor: AppColors.primary,
                              text: badges[index]["button"]!,
                              textStyle: Theme.of(context).textTheme.labelSmall?.copyWith(color: AppColors.primaryMid),
                              onPressed: () {},
                              isOutlined: true,
                            ),
                          ],
                        ),
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(String number, String label, Color numberColor, BuildContext context) {
    return Container(
      height: SizeConfig.getHeight(89),
      width: SizeConfig.getWidth(158),
      decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(10)),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            number,
            style: Theme.of(
              context,
            ).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w700, color: numberColor),
          ),
          Text(
            label,
            style: Theme.of(
              context,
            ).textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w300, color: AppColors.blackLight),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildGoalCard(String title, String streak, double progress, String progressText, BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: SizeConfig.getWidth(20), vertical: SizeConfig.getHeight(10)),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: Text(title, style: Theme.of(context).textTheme.titleSmall)),
              SvgPicture.asset(AppImages.editIcon, height: SizeConfig.getHeight(20), width: SizeConfig.getWidth(20)),
            ],
          ),

          SizedBox(height: SizeConfig.getHeight(5)),
          Row(
            children: [
              SvgPicture.asset(AppImages.streakIcon),
              SizedBox(width: SizeConfig.getWidth(3)),
              Text(streak, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Color(0xff858585))),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(progressText, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Color(0xff858585))),
            ],
          ),
          SizedBox(height: SizeConfig.getHeight(5)),
          GradientProgressIndicatorWidget(value: progress),
        ],
      ),
    );
  }

}
