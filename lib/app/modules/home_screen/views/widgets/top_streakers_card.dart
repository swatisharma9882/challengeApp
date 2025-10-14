import 'package:flutter/material.dart';
import 'package:sworn_app/core/themes/colors.dart';
import 'package:sworn_app/core/themes/images.dart';
import 'package:sworn_app/generated/l10n.dart';
import 'package:sworn_app/presentation/widgets/common_icon_text_row.dart';
import 'package:sworn_app/presentation/widgets/custom_elevated_button.dart';
import 'package:sworn_app/presentation/widgets/size_config.dart';

class TopStreakersCard extends StatelessWidget {
  const TopStreakersCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: SizeConfig.getWidth(20), vertical: SizeConfig.getHeight(15)),
      height: SizeConfig.getHeight(333),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(10), color: AppColors.yellowLight),
      child: Column(
        children: [
          IconTextRow(
            iconPath: AppImages.medalIcon,
            iconSize: SizeConfig.getHeight(30),
            text: S.of(context).topStreakersThisWeek,
            spacing: SizeConfig.getWidth(5),
            textStyle: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600, color: const Color(0xff1E1E1E)),
          ),
          SizedBox(height: SizeConfig.getHeight(18)),
          Expanded(
            child: ListView.separated(
              itemBuilder: (context, index) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: SizeConfig.getWidth(70),
                          height: SizeConfig.getHeight(70),
                          padding: const EdgeInsets.all(3),
                          decoration: BoxDecoration(shape: BoxShape.circle, gradient: AppColors.buttonGradient),
                          child: Image.asset(AppImages.userImage, fit: BoxFit.contain),
                        ),
                        SizedBox(width: SizeConfig.getWidth(25)),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Emily Park',
                              style: Theme.of(context).textTheme.labelMedium?.copyWith(fontWeight: FontWeight.w500),
                            ),
                            Text(
                              'Fitness',
                              style: Theme.of(context).textTheme.labelSmall?.copyWith(color: AppColors.textGrey),
                            ),
                          ],
                        ),
                      ],
                    ),
                    CustomElevatedButton(
                      height: SizeConfig.getHeight(35),
                      text: '45',
                      textStyle: Theme.of(context).textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w600),
                      leadingImagePath: AppImages.streakIcon,
                      leadingType: ButtonLeadingType.svg,
                      onPressed: () {},
                      color: AppColors.blackLight,
                      borderRadius: 5,
                    ),
                  ],
                );
              },
              separatorBuilder: (context, index) => const SizedBox(height: 18),
              itemCount: 4,
            ),
          ),
        ],
      ),
    );
  }
}
