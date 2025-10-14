import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sworn_app/core/themes/colors.dart';
import 'package:sworn_app/core/themes/images.dart';
import 'package:sworn_app/presentation/widgets/common_icon_text_row.dart';
import 'package:sworn_app/presentation/widgets/custom_elevated_button.dart';
import 'package:sworn_app/presentation/widgets/size_config.dart';

class TodayProgressWidget extends StatelessWidget {
  const TodayProgressWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return    Container(
      padding: EdgeInsets.symmetric(horizontal: SizeConfig.getWidth(20), vertical: SizeConfig.getHeight(15)),
      height: SizeConfig.getHeight(250),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        gradient: LinearGradient(
          begin: Alignment.bottomRight,
          end: Alignment.topLeft,
          colors: [
            Color.fromRGBO(250, 183, 23, 0.5),
            Colors.black.withValues(alpha: 0.1),
            Colors.black12.withValues(alpha: 0.2),
            Color.fromRGBO(250, 183, 23, 0.9),
          ],
          stops: const [0.0, 0.55, 0.75, 1.0],
        ),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          IconTextRow(
            iconPath: AppImages.progressIcon,
            text: 'Your Progress Today',
            spacing: SizeConfig.getWidth(10),
            textStyle: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: SizeConfig.getHeight(15)),
          Expanded(
            child: ListView.separated(
              itemBuilder: (context, index) {
                return Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: SizeConfig.getWidth(20),
                    vertical: SizeConfig.getHeight(10),
                  ),
                  height: SizeConfig.getHeight(70),
                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(10), color: Colors.black),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Text(
                              '10,000 Steps daily',
                              style: Theme.of(context).textTheme.titleSmall?.copyWith(color: AppColors.white),
                            ),
                          ),
                          SizedBox(height: SizeConfig.getHeight(5)),
                          Row(
                            children: [
                              SvgPicture.asset(AppImages.streakIcon),
                              SizedBox(width: SizeConfig.getWidth(3)),
                              Text(
                                '7 days streak',
                                style: Theme.of(
                                  context,
                                ).textTheme.bodySmall?.copyWith(color: Color(0xffBBBBBB)),
                              ),
                            ],
                          ),
                        ],
                      ),

                      CustomElevatedButton(
                        height: SizeConfig.getHeight(35),
                        text: 'Done',

                        onPressed: () {},
                        gradient: AppColors.textGradient,
                        textStyle: Theme.of(context).textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w600),
                        borderRadius: 8,
                      ),
                    ],
                  ),
                );
              },
              separatorBuilder: (context, index) {
                return SizedBox(height: SizeConfig.getHeight(20));
              },
              itemCount: 5,
            ),
          ),
        ],
      ),
    );
  }
}
