import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';
import 'package:sworn_app/app/modules/profile_screen/controllers/profile_screen_controller.dart';
import 'package:sworn_app/core/themes/colors.dart';
import 'package:sworn_app/core/themes/images.dart';
import 'package:sworn_app/presentation/widgets/custom_elevated_button.dart';
import 'package:sworn_app/presentation/widgets/size_config.dart';

class ProfileBadgesWidget extends GetView<ProfileScreenController> {
  const ProfileBadgesWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25.0,vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Badge Collection',style: Theme.of(context).textTheme.labelLarge,),
          SizedBox(height: SizeConfig.getHeight(15),),
          ListView.separated(
              physics: NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemBuilder: (e,index){return    Padding(
                padding: const EdgeInsets.symmetric(horizontal: 5.0),
                child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                Image.asset(AppImages.badgesIcon, height: SizeConfig.getHeight(62), width: SizeConfig.getWidth(64)),
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                          text: 'Day 0 – Sworn In\n',
                          style:Theme.of(context).textTheme.labelSmall?.copyWith(color: AppColors.white,fontWeight: FontWeight.w700)
                      ),
                      TextSpan(
                          text: 'Welcome to the community!',
                          style:Theme.of(context).textTheme.labelSmall?.copyWith(color: AppColors.white,fontWeight: FontWeight.w300)
                      ),
                    ],
                  ),
                ),
                CustomElevatedButton(
                  width: SizeConfig.getWidth(84),
                  height: SizeConfig.getHeight(25),
                  padding:EdgeInsets.symmetric(horizontal: 5),
                  borderColor: AppColors.primary,
                  text: 'cjk',
                  textStyle: Theme.of(context).textTheme.labelSmall?.copyWith(color: AppColors.primaryMid),
                  onPressed: () {},
                  isOutlined: true,
                ),
                          ],
                        ),
              ); }, separatorBuilder: (e,index){return SizedBox(height: SizeConfig.getHeight(25),);}, itemCount: 10)

        ],
      ),
    );
  }
}
